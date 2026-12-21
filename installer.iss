; Script Inno Setup pentru Haimana Radio Chat (Windows)
#define MyAppName "Haimana Radio Chat"
#define MyAppVersion "1.1"
#define MyAppPublisher "GOP Ovidiu"
#define MyAppURL "https://haimanaradio.go.ro/"
#define MyAppExeName "HaimanaRadioChat.exe"

[Setup]
AppId={{8F3B7C2A-9D4E-4B1F-A6C2-5E8D1F4A7B3C}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppSupportPhone=+40 766 517 650
AppComments=Aplicatie creata si dezvoltata de GOP Ovidiu in Decembrie 2026, Telefon de contact si WhatsApp +40 766 517 650.
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
InfoBeforeFile=DESPRE.txt
OutputDir=dist
OutputBaseFilename=HaimanaRadioChat_Setup
SetupIconFile=app.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName}
WizardImageFile=wizard_image.bmp
WizardSmallImageFile=wizard_small.bmp
WizardStyle=modern
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
VersionInfoVersion=1.1.0.0
VersionInfoCompany=GOP Ovidiu
VersionInfoDescription=Installer Haimana Radio Chat - Creat de GOP Ovidiu in Decembrie 2026
VersionInfoCopyright=Aplicatie creata si dezvoltata de GOP Ovidiu in Decembrie 2026, Telefon de contact si WhatsApp +40 766 517 650.
VersionInfoProductName=Haimana Radio Chat

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "HaimanaRadioChat.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "app.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "DESPRE.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\app.ico"
Name: "{group}\Dezinstalare {#MyAppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\app.ico"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
