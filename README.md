# ESP-IDF Project Template

Template de projet ESP-IDF multi-cibles, pensé pour être dupliqué puis ouvert dans CLion.

## Objectif

Ce dépôt sert de squelette versionné pour démarrer rapidement un nouveau firmware ESP-IDF en C++.

Il est conçu pour :
- mutualiser une base commune entre plusieurs cibles ESP ;
- éviter de versionner les fichiers générés ;
- rester compatible avec le flux standard ESP-IDF (`idf.py set-target`, `idf.py build`) ;
- faciliter l'ouverture du projet dans CLion.

## Cibles prévues

Les fichiers `sdkconfig.defaults.*` fournis couvrent ces cibles :
- `esp32`
- `esp32s3`
- `esp32c3`
- `esp32c6`

## Créer un nouveau projet à partir du template

### Linux / macOS

```bash
./scripts/create-from-template.sh ../MyEspProject MyEspProject
```

### Windows PowerShell

```powershell
.\scripts\create-from-template.ps1 -DestinationPath ..\MyEspProject -ProjectName MyEspProject
```

## Premier démarrage

Dans le projet cloné :

```bash
idf.py set-target esp32s3
idf.py build
```

Changez `esp32s3` selon votre cible.

## Règles de configuration

- `sdkconfig` n'est **pas** versionné ;
- `sdkconfig.defaults` contient les options communes ;
- `sdkconfig.defaults.<target>` contient les différences par cible ;
- après un changement de puce, utilisez `idf.py set-target <target>` ;
- si vous changez de famille de puce sur un projet déjà configuré, un `idf.py fullclean` est prudent avant reconstruction.

## CLion

Ouvrez simplement le dossier du projet dans CLion après avoir configuré l'environnement ESP-IDF.

Les templates de fichiers placés dans `.idea/fileTemplates/` peuvent servir de base au projet courant pour créer plus vite de nouveaux composants ou fichiers source.
