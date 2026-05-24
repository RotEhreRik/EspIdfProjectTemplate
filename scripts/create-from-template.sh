#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ]; then
    echo "Usage: $0 <destination-path> <project-name>"
    exit 1
fi

DestinationPath="$1"
ProjectName="$2"
TemplateRoot="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ -e "$DestinationPath" ]; then
    echo "Destination already exists: $DestinationPath"
    exit 1
fi

mkdir -p "$DestinationPath"
cp -R "$TemplateRoot/." "$DestinationPath/"
rm -rf "$DestinationPath/.git" "$DestinationPath/build" "$DestinationPath/managed_components"
rm -f "$DestinationPath/sdkconfig" "$DestinationPath/sdkconfig.old"

sed -i.bak "s/project(EspIdfApplication)/project(${ProjectName})/" "$DestinationPath/CMakeLists.txt"
rm -f "$DestinationPath/CMakeLists.txt.bak"

echo "Project created at: $DestinationPath"
echo "Next steps:"
echo "  cd $DestinationPath"
echo "  idf.py set-target esp32s3"
echo "  idf.py build"
