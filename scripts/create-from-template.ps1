param(
    [Parameter(Mandatory = $true)]
    [string]$DestinationPath,

    [Parameter(Mandatory = $true)]
    [string]$ProjectName
)

$TemplateRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

if (Test-Path $DestinationPath) {
    throw "Destination already exists: $DestinationPath"
}

New-Item -ItemType Directory -Path $DestinationPath | Out-Null

$ExcludedNames = @('.git', 'build', 'sdkconfig', 'sdkconfig.old', 'managed_components')

Get-ChildItem -LiteralPath $TemplateRoot -Force | ForEach-Object {
    if ($ExcludedNames -contains $_.Name) {
        return
    }

    Copy-Item -LiteralPath $_.FullName -Destination $DestinationPath -Recurse -Force
}

$CMakeListsPath = Join-Path $DestinationPath 'CMakeLists.txt'
$CMakeListsContent = Get-Content -LiteralPath $CMakeListsPath -Raw
$CMakeListsContent = $CMakeListsContent.Replace('project(EspIdfApplication)', "project($ProjectName)")
Set-Content -LiteralPath $CMakeListsPath -Value $CMakeListsContent -Encoding utf8

Write-Host "Project created at: $DestinationPath"
Write-Host "Next steps:"
Write-Host "  cd $DestinationPath"
Write-Host "  idf.py set-target esp32s3"
Write-Host "  idf.py build"
