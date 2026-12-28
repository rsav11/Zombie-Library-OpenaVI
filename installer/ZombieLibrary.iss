; The Zombie library setup, built by .github/workflows/build.yml with Inno Setup 6:
;   ISCC /DAppVersion=1.2.0 /DSourceDir=<published app> /DOutputDir=<folder> installer\ZombieLibrary.iss
; It installs for the current user, so neither installing nor updating asks for administrator rights. The app runs newer
; setups with /SILENT /RELAUNCH to update itself (MainViewModel.Updates.cs).

#ifndef AppVersion
  #error Pass the version: /DAppVersion=1.2.0
#endif
#ifndef SourceDir
  #define SourceDir "..\artifacts\publish\ZombieLibrary"
#endif
#ifndef OutputDir
  #define OutputDir "..\artifacts\setup"
#endif
#ifndef WebsiteUrl
  #define WebsiteUrl ""
#endif
#define AppExe "ZombieLibrary.App.exe"

[Setup]
; Windows and later setups know the installed Zombie library by this ID: never change it.
AppId={{AC4D328F-0C70-408A-8EF4-1E840714342A}
AppName=Zombie library
AppVersion={#AppVersion}
AppVerName=Zombie library {#AppVersion}
AppPublisher=D2 X Rs
AppPublisherURL={#WebsiteUrl}
AppSupportURL={#WebsiteUrl}
AppUpdatesURL={#WebsiteUrl}
VersionInfoVersion={#AppVersion}
VersionInfoDescription=Zombie library Setup
VersionInfoProductName=Zombie library
PrivilegesRequired=lowest
DefaultDirName={autopf}\ZombieLibrary
DefaultGroupName=Zombie library
DisableProgramGroupPage=yes
DisableDirPage=auto
DisableWelcomePage=yes
ShowLanguageDialog=auto
UninstallDisplayName=Zombie library
UninstallDisplayIcon={app}\{#AppExe}
SetupIconFile=..\src\ZombieLibrary.App\Assets\App.ico
WizardStyle=modern dynamic
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
Compression=lzma2/max
SolidCompression=yes
CloseApplications=yes
RestartApplications=no
OutputDir={#OutputDir}
OutputBaseFilename=ZombieLibrary-{#AppVersion}-setup

[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "de"; MessagesFile: "compiler:Languages\German.isl"
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "fr"; MessagesFile: "compiler:Languages\French.isl"
Name: "hu"; MessagesFile: "compiler:Languages\Hungarian.isl"
Name: "it"; MessagesFile: "compiler:Languages\Italian.isl"
Name: "ja"; MessagesFile: "compiler:Languages\Japanese.isl"
Name: "ko"; MessagesFile: "compiler:Languages\Korean.isl"
Name: "pl"; MessagesFile: "compiler:Languages\Polish.isl"
Name: "ptbr"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "tr"; MessagesFile: "compiler:Languages\Turkish.isl"
Name: "uk"; MessagesFile: "compiler:Languages\Ukrainian.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\ZombieLibrary"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\ZombieLibrary"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,Zombie library}"; Flags: nowait postinstall skipifsilent
Filename: "{app}\{#AppExe}"; Flags: nowait; Check: IsUpdate

[Code]
{ The app updates itself with /RELAUNCH, and opens again when the update is in. }
function IsUpdate: Boolean;
var
  Index: Integer;
begin
  Result := False;
  for Index := 1 to ParamCount do
    if CompareText(ParamStr(Index), '/RELAUNCH') = 0 then
      Result := WizardSilent;
end;

{ Options > File associations registers Zombie library.<extension> types for the user. The ones that open this copy go with it. }
procedure RemoveFileAssociations;
var
  Types: TArrayOfString;
  Index: Integer;
  Command, Extension: String;
begin
  if not RegGetSubkeyNames(HKCU, 'Software\Classes', Types) then
    exit;
  for Index := 0 to GetArrayLength(Types) - 1 do
  begin
    if Pos('Zombie library.', Types[Index]) <> 1 then
      continue;
    if not RegQueryStringValue(HKCU, 'Software\Classes\' + Types[Index] + '\shell\open\command', '', Command) then
      continue;
    if Pos(Lowercase(ExpandConstant('{app}\')), Lowercase(Command)) = 0 then
      continue;
    Extension := Copy(Types[Index], Length('Zombie library') + 1, Length(Types[Index]));
    RegDeleteValue(HKCU, 'Software\Classes\' + Extension + '\OpenWithProgids', Types[Index]);
    RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\' + Types[Index]);
  end;
end;

{ Windows lets nobody write to the program of a running app. }
function IsRunning: Boolean;
var
  Exe: String;
  Stream: TFileStream;
begin
  Result := False;
  Exe := ExpandConstant('{app}\{#AppExe}');
  if not FileExists(Exe) then
    exit;
  try
    Stream := TFileStream.Create(Exe, fmOpenReadWrite or fmShareDenyNone);
    Stream.Free;
  except
    Result := True;
  end;
end;

{ An open Zombie library would keep its files. A silent uninstall stops, any other asks to close it. }
function InitializeUninstall: Boolean;
begin
  Result := True;
  while Result and IsRunning do
    Result := not UninstallSilent and
      (MsgBox(FmtMessage(SetupMessage(msgUninstallAppRunningError), ['Zombie library']), mbError, MB_OKCANCEL) = IDOK);
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usUninstall then
    RemoveFileAssociations;
end;
