[Setup]
AppName=Freezer
AppVersion=1.0
DefaultDirName={localappdata}\Programs\Freezer
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
OutputDir=..\dist
OutputBaseFilename=Freezer-Setup
SetupIconFile=..\assets\freezer.ico
UninstallDisplayIcon={app}\Freezer.exe
[Tasks]
Name: desktopicon; Description: "Create a desktop shortcut"
[Files]
Source: "..\dist\Freezer\*"; DestDir: "{app}"; Flags: recursesubdirs
[Icons]
Name: "{autoprograms}\Freezer"; Filename: "{app}\Freezer.exe"
Name: "{autodesktop}\Freezer"; Filename: "{app}\Freezer.exe"; Tasks: desktopicon
[Run]
Filename: "{app}\Freezer.exe"; Description: "Run Freezer"; Flags: nowait postinstall skipifsilent
