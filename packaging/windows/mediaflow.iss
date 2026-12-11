; Inno Setup script for the MediaFlow Windows installer.
; Built in CI with:  iscc /DAppVersion=1.2.3 /DSourceDir=<release bundle> /DOutputDir=<dir> mediaflow.iss

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "..\..\build\windows\x64\runner\Release"
#endif
#ifndef OutputDir
  #define OutputDir "..\..\dist"
#endif

[Setup]
AppId={{6F1E2B7A-3C4D-4E5F-9A8B-1C2D3E4F5A6B}
AppName=MediaFlow
AppVersion={#AppVersion}
AppPublisher=MediaFlow Community
AppPublisherURL=https://github.com/AshkanWatson/MediaFlow
AppSupportURL=https://github.com/AshkanWatson/MediaFlow/issues
AppUpdatesURL=https://github.com/AshkanWatson/MediaFlow/releases
DefaultDirName={autopf}\MediaFlow
DefaultGroupName=MediaFlow
DisableProgramGroupPage=yes
PrivilegesRequiredOverridesAllowed=dialog
OutputDir={#OutputDir}
OutputBaseFilename=MediaFlow
SetupIconFile=..\..\windows\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\mediaflow.exe
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\MediaFlow"; Filename: "{app}\mediaflow.exe"
Name: "{autodesktop}\MediaFlow"; Filename: "{app}\mediaflow.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\mediaflow.exe"; Description: "{cm:LaunchProgram,MediaFlow}"; Flags: nowait postinstall skipifsilent
