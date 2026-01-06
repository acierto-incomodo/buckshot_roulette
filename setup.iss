[Setup]
AppName=Buckshot Roulette by StormGamesStudios
AppVersion=1.0.3
DefaultDirName={userappdata}\StormGamesStudios\NewGameDir\BuckshotRoulette
DefaultGroupName=StormGamesStudios
OutputDir=C:\Users\mapsp\Documents\GitHub\buckshot_roulette\output
OutputBaseFilename=BuckshotRoulette_Launcher_Installer
Compression=lzma
SolidCompression=yes
AppCopyright=Copyright © 2025 StormGamesStudios. All rights reserved.
VersionInfoCompany=StormGamesStudios
AppPublisher=StormGamesStudios
SetupIconFile=buckshot_roulette.ico
VersionInfoVersion=1.0.3.0
DisableDirPage=yes
DisableProgramGroupPage=yes

[Files]
; Archivos del lanzador
Source: "C:\Users\mapsp\Documents\GitHub\buckshot_roulette\dist\installer_updater.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\mapsp\Documents\GitHub\buckshot_roulette\buckshot_roulette.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "C:\Users\mapsp\Documents\GitHub\buckshot_roulette\buckshot_roulette.png"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
; Acceso directo en el escritorio
; Name: "{userdesktop}\Buckshot Roulette"; Filename: "{app}\installer_updater.exe"; IconFilename: "{app}\buckshot_roulette.ico"; Comment: "Lanzador de Buckshot Roulette"; WorkingDir: "{app}"

; Acceso directo en el menú de inicio dentro de la carpeta StormGamesStudios
Name: "{commonprograms}\StormGamesStudios\Buckshot Roulette"; Filename: "{app}\installer_updater.exe"; IconFilename: "{app}\buckshot_roulette.ico"; Comment: "Lanzador de Buckshot Roulette"; WorkingDir: "{app}"
Name: "{commonprograms}\StormGamesStudios\Desinstalar Buckshot Roulette"; Filename: "{uninstallexe}"; IconFilename: "{app}\buckshot_roulette.ico"; Comment: "Desinstalar Buckshot Roulette"

[Registry]
; Guardar ruta de instalación para poder desinstalar
Root: HKCU; Subkey: "Software\Buckshot Roulette"; ValueType: string; ValueName: "Install_Dir"; ValueData: "{app}"

[UninstallDelete]
; Eliminar carpeta del appdata y acceso directo
Type: filesandordirs; Name: "{app}"

[Run]
; Ejecutar el lanzador después de la instalación
Filename: "{app}\installer_updater.exe"; Description: "Ejecutar Buckshot Roulette"; Flags: nowait postinstall skipifsilent
