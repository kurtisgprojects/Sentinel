; Sentinel installer (Inno Setup 6). Sentinel was called Aegis until 0.9.12; the file keeps its old name.
; Build: ISCC.exe /DAppVersion=0.9.2 /DAppSrc=<folder with the app's boot.js, src, ui, node_modules> aegis.iss
; Installs for the current Windows user only (no administrator needed), into %LOCALAPPDATA%\Programs\Sentinel (an
; Aegis install is updated where it is), so Sentinel's own signed updates can be written next to it. Your profile (%APPDATA%\Aegis) is never touched by the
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
AppName=Sentinel
AppVersion={#AppVersion}
AppVerName=Sentinel {#AppVersion}
AppPublisher=Kurtis
AppPublisherURL=https://github.com/kurtisgprojects/sentinel
AppSupportURL=https://github.com/kurtisgprojects/sentinel/releases
DefaultDirName={localappdata}\Programs\Sentinel
DefaultGroupName=Sentinel
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=
OutputDir=Output
OutputBaseFilename=Sentinel-Setup-{#AppVersion}
SetupIconFile={#Runtime}\Sentinel.ico
UninstallDisplayIcon={app}\Sentinel.exe
UninstallDisplayName=Sentinel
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
Name: "defaultbrowser"; Description: "Offer Sentinel as a web browser in Windows (you choose the default in Windows Settings)"; GroupDescription: "Windows:"

[Files]
; the browser engine (Electron), as it comes
Source: "{#Runtime}\Sentinel.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\*.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\*.pak"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\*.bin"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\icudtl.dat"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\vk_swiftshader_icd.json"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\version"; DestDir: "{app}"; Flags: ignoreversion
; castlabs Electron only: the Widevine (VMP) signature of Sentinel.exe, which must sit next to it
Source: "{#Runtime}\*.sig"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist
Source: "{#Runtime}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\LICENSES.chromium.html"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Runtime}\locales\*"; DestDir: "{app}\locales"; Flags: ignoreversion recursesubdirs
; Sentinel itself (its start-up file, which picks the newest checked update, and this version's code)
Source: "{#AppSrc}\*"; DestDir: "{app}\resources\app"; Flags: ignoreversion recursesubdirs createallsubdirs; Excludes: "versions\*"

[InstallDelete]
; an older install's code (updates in versions\ are kept: Sentinel uses the newest one that's checked)
Type: filesandordirs; Name: "{app}\resources\app\src"
Type: filesandordirs; Name: "{app}\resources\app\ui"
; the Aegis name (before 0.9.12): its program file and shortcuts, replaced by Sentinel's
Type: files; Name: "{app}\Sentinel.exe"
Type: files; Name: "{app}\Sentinel.exe.sig"
Type: files; Name: "{autoprograms}\Aegis.lnk"
Type: files; Name: "{autodesktop}\Aegis.lnk"

[UninstallDelete]
Type: filesandordirs; Name: "{app}\resources\app\versions"

[Icons]
Name: "{autoprograms}\Sentinel"; Filename: "{app}\Sentinel.exe"; AppUserModelID: "Aegis.Browser"
Name: "{autodesktop}\Sentinel"; Filename: "{app}\Sentinel.exe"; Tasks: desktopicon

[Registry]
; Sentinel as a browser Windows knows about (Settings > Apps > Default apps). Per user; removed on uninstall.
; The key and class names keep the old Aegis name so a default-browser choice made before the rename still works.
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis"; ValueType: string; ValueData: "Sentinel"; Flags: uninsdeletekey; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\DefaultIcon"; ValueType: string; ValueData: "{app}\Sentinel.exe,0"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\shell\open\command"; ValueType: string; ValueData: """{app}\Sentinel.exe"""; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; ValueType: string; ValueName: "ApplicationName"; ValueData: "Sentinel"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; ValueType: string; ValueName: "ApplicationDescription"; ValueData: "Sentinel: a small, private web browser"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; ValueType: string; ValueName: "ApplicationIcon"; ValueData: "{app}\Sentinel.exe,0"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities\URLAssociations"; ValueType: string; ValueName: "http"; ValueData: "AegisURL"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities\URLAssociations"; ValueType: string; ValueName: "https"; ValueData: "AegisURL"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\RegisteredApplications"; ValueType: string; ValueName: "Aegis"; ValueData: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; Flags: uninsdeletevalue; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Classes\AegisURL"; ValueType: string; ValueData: "Sentinel web address"; Flags: uninsdeletekey; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Classes\AegisURL"; ValueType: string; ValueName: "URL Protocol"; ValueData: ""; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Classes\AegisURL\DefaultIcon"; ValueType: string; ValueData: "{app}\Sentinel.exe,0"; Tasks: defaultbrowser
Root: HKCU; Subkey: "Software\Classes\AegisURL\shell\open\command"; ValueType: string; ValueData: """{app}\Sentinel.exe"" ""%1"""; Tasks: defaultbrowser

; An install from before the rename that was offered as a browser keeps working even if that box is unticked now:
; its commands are pointed at Sentinel.exe (Aegis.exe is removed above).
Root: HKCU; Subkey: "Software\Classes\AegisURL\shell\open\command"; ValueType: string; ValueData: """{app}\Sentinel.exe"" ""%1"""; Check: WasOffered
Root: HKCU; Subkey: "Software\Classes\AegisURL\DefaultIcon"; ValueType: string; ValueData: "{app}\Sentinel.exe,0"; Check: WasOffered
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\shell\open\command"; ValueType: string; ValueData: """{app}\Sentinel.exe"""; Check: WasOffered
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\DefaultIcon"; ValueType: string; ValueData: "{app}\Sentinel.exe,0"; Check: WasOffered
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; ValueType: string; ValueName: "ApplicationIcon"; ValueData: "{app}\Sentinel.exe,0"; Check: WasOffered
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis"; ValueType: string; ValueData: "Sentinel"; Check: WasOffered
Root: HKCU; Subkey: "Software\Clients\StartMenuInternet\Aegis\Capabilities"; ValueType: string; ValueName: "ApplicationName"; ValueData: "Sentinel"; Check: WasOffered

[Run]
Filename: "{app}\Sentinel.exe"; Description: "Open Sentinel now"; Flags: nowait postinstall skipifsilent

[Code]
var Offered: Integer;
// True when an earlier install registered Aegis as a browser (checked once, before anything is written).
function WasOffered: Boolean;
begin
  if Offered = 0 then
    if RegKeyExists(HKEY_CURRENT_USER, 'Software\Classes\AegisURL\shell\open\command') then Offered := 1 else Offered := 2;
  Result := Offered = 1;
end;

function InitializeSetup: Boolean;
begin
  WasOffered;
  Result := True;
end;
