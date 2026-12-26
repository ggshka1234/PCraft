#define Build "..\PCraft"
[Setup]
AppId=PCraft.Launcher
AppName=PCraft
AppVersion=2.4.0
DefaultDirName={localappdata}\Programs\PCraft
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\outputs
OutputBaseFilename=PCraft-2.4.0-Setup-x64
SetupIconFile=PCraft.ico
UninstallDisplayIcon={app}\PCraft.exe
Compression=lzma2/fast
SolidCompression=yes
WizardStyle=modern
DisableProgramGroupPage=yes
CloseApplicationsFilter=PCraft.exe,PrivacyCraft.jar

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#Build}\*"; Excludes: "\PCraft.exe,\PCraft.bat"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Build}\PCraft.exe"; DestDir: "{app}"; DestName: "PCraft-native.exe"; Flags: ignoreversion
Source: "PCraft.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "PCraft.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "runtime\jdk-21.0.13.1+2-jre\*"; DestDir: "{app}\jdk-21.0.13.1+2-jre"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{userprograms}\PCraft"; Filename: "{app}\PCraft.exe"; WorkingDir: "{app}"
Name: "{userdesktop}\PCraft"; Filename: "{app}\PCraft.exe"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\PCraft.exe"; WorkingDir: "{app}"; Description: "Запустить PCraft"; Flags: nowait postinstall skipifsilent
