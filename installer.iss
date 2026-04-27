; ============================================================
;  Inno Setup Installer — Evidencija Kljuceva i Filmova KC Bar
; ============================================================

#define AppName      "Evidencija Kljuceva i Filmova KC Bar"
#define AppVersion   "1.0.0"
#define AppPublisher "KC Bar"
#define AppExeName   "EvidencijaKCBar.exe"
#define AppId        "{A1B2C3D4-E5F6-7890-ABCD-EF1234567890}"

[Setup]
AppId={{#AppId}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={autopf}\KCBar\Evidencija
DefaultGroupName={#AppName}
AllowNoIcons=yes
OutputDir=.\installer_output
OutputBaseFilename=EvidencijaKCBar_Setup_v{#AppVersion}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
SetupIconFile=icon.ico
PrivilegesRequired=lowest
DisableProgramGroupPage=yes
DisableDirPage=no
UninstallDisplayName={#AppName}
VersionInfoVersion={#AppVersion}
VersionInfoCompany={#AppPublisher}
VersionInfoDescription=KC Bar Bioskop — Evidencija Kljuceva i Filmova

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Kreirati ikonu na radnoj povrsini"; GroupDescription: "Dodatne opcije:"; Flags: unchecked

[Files]
; Glavni executable
Source: "release\{#AppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "icon.ico"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist

; Qt5 DLL-ovi
Source: "release\Qt5Core.dll";          DestDir: "{app}"; Flags: ignoreversion
Source: "release\Qt5Gui.dll";           DestDir: "{app}"; Flags: ignoreversion
Source: "release\Qt5Widgets.dll";       DestDir: "{app}"; Flags: ignoreversion
Source: "release\Qt5PrintSupport.dll";  DestDir: "{app}"; Flags: ignoreversion

; Qt platformski plugin
Source: "release\platforms\qwindows.dll"; DestDir: "{app}\platforms"; Flags: ignoreversion

; Qt PrintSupport plugin (za PDF export)
Source: "release\printsupport\windowsprintersupport.dll"; DestDir: "{app}\printsupport"; Flags: ignoreversion skipifsourcedoesntexist

; Visual C++ Runtime
Source: "release\vcruntime140.dll";      DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist
Source: "release\vcruntime140_1.dll";    DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist
Source: "release\msvcp140.dll";          DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist

; Stilovi
Source: "release\styles\qwindowsvistastyle.dll"; DestDir: "{app}\styles"; Flags: ignoreversion skipifsourcedoesntexist

[Icons]
Name: "{group}\{#AppName}";       Filename: "{app}\{#AppExeName}"
Name: "{group}\Deinstalacija";    Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "Pokrenuti aplikaciju"; Flags: nowait postinstall skipifsilent

[UninstallDelete]
Type: filesandordirs; Name: "{app}"
