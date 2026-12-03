; Aegis installer (Inno Setup 6). Build: ISCC.exe /DAppVersion=0.9.2 /DAppSrc=<folder with the app's boot.js, src, ui, node_modules> aegis.iss
; Installs for the current Windows user only (no administrator needed), into %LOCALAPPDATA%\Programs\Aegis, so
; Aegis's own signed updates can be written next to it. Your profile (%APPDATA%\Aegis) is never touched by the
; installer or the uninstaller.
#ifndef AppVersion
  #define AppVersion "0.9.2"
#endif
#ifndef AppSrc
  #error AppSrc must point at the app folder (boot.js, package.json, src, ui, build, node_modules)
#endif
#ifndef Runtime
  #define Runtime ".."
#endif

[Setup]
AppId={{6E2C1D7B-5A3F-4C8E-9B1A-AE615A0E0001}
AppName=Aegis
AppVersion={#AppVersion}
AppVerName=Aegis {#AppVersion}
AppPublisher=Kurtis
AppPublisherURL=https://github.com/kurtisgprojects/aegis
AppSupportURL=https://github.com/kurtisgprojects/aegis/releases
DefaultDirName={localappdata}\Programs\Aegis
DefaultGroupName=Aegis
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=
OutputDir=Output
OutputBaseFilename=Aegis-Setup-{#AppVersion}
SetupIconFile={#Runtime}\Aegis.ico
UninstallDisplayIcon={app}\Aegis.exe
UninstallDisplayName=Aegis
Compression=lzma2/ultra64
SolidCompression=yes
LZMAUseSeparateProcess=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
WizardStyle=modern
CloseApplications=yes
RestartApplications=no
ChangesAssociations=yes

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Shortcuts:"
Name: "defaultbrowser"; Description: "Offer Aegis as a web browser in Windows (you choose the default in Windows Settings)"; GroupDescription: "Windows:"

[Files]
; the browser engine (Electron), as it comes
Source: "{#Runtime}\Aegis.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\*.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\*.pak"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\*.bin"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\icudtl.dat"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\vk_swiftshader_icd.json"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\version"; DestDir: "{app}"; Flags: ignoreversion
; castlabs Electron only: the Widevine (VMP) signature of Aegis.exe, which must sit next to it
Source: "{#Runtime}\*.sig"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist
Source: "{#Runtime}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\LICENSES.chromium.html"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\locales\*"; DestDir: "{app}\locales"; Flags: ignoreversion recursesubdirs
; Aegis itself (its start-up file, which picks the newest checked update, and this version's code)
Source: "{#AppSrc}\*"; DestDir: "{app}\resources\app"; Flags: ignoreversion recursesubdirs createallsubdirs; Excludes: "versions\*"

[InstallDelete]
; an older install's code (updates in versions\ are kept: Aegis uses the newest one that's checked)
Type: filesandordirs; Name: "{app}\resources\app\src"
Type: filesandordirs; Name: "{app}\resources\app\ui"

[UninstallDelete]
Type: filesandordirs; Name: "{app}\resources\app\versions"

[Icons]
Name: "{autoprograms}\Aegis"; Filename: "{app}\Aegis.exe"; AppUserModelID: "Aegis.Browser"
Name: "{autodesktop}\Aegis"; Filename: "{app}\Aegis.exe"; Tasks: desktopicon

[Registry]
; Aegis as a browser Windows knows about (Settings > Apps > Default apps). Per user; removed on uninstall.
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis"; ValueType: string; ValueData: "Aegis"; Flags: uninsdeletekey; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\DefaultIcon"; ValueType: string; ValueData: "{app}\Aegis.exe,0"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\shell\open\command"; ValueType: string; ValueData: """{app}\Aegis.exe"""; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; ValueType: string; ValueName: "ApplicationName"; ValueData: "Aegis"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; ValueType: string; ValueName: "ApplicationDescription"; ValueData: "Aegis: a small, private web browser"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; ValueType: string; ValueName: "ApplicationIcon"; ValueData: "{app}\Aegis.exe,0"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities\URLAssociations"; ValueType: string; ValueName: "http"; ValueData: "AegisURL"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities\URLAssociations"; ValueType: string; ValueName: "https"; ValueData: "AegisURL"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\RegisteredApplications"; ValueType: string; ValueName: "Aegis"; ValueData: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; Flags: uninsdeletevalue; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Classes\AegisURL"; ValueType: string; ValueData: "Aegis web address"; Flags: uninsdeletekey; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Classes\AegisURL"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Classes\AegisURL\DefaultIcon"; ValueType: string; ValueData: "{app}\Aegis.exe,0"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Classes\AegisURL\shell\open\command"; ValueType: string; ValueData: """{app}\Aegis.exe"" ""%1"""; Tasks: defaultbrowser

[Run]
Filename: "{app}\Aegis.exe"; Description: "Open Aegis now"; Flags: nowait postinstall skipifsilent
