; Inno Setup script for Torchio. Built in CI by .github/workflows/release.yml:
;   ISCC /DMyAppVersion=0.1.0 /DSourceDir=dist installer\torchio.iss
; Per-user install: no administrator rights, files under %LOCALAPPDATA%\Programs\Torchio.

#ifndef MyAppVersion
  #define MyAppVersion "0.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "dist"
#endif

#define MyAppName "Torchio"
#define MyAppExe "torchio.exe"

[Setup]
; Fixed forever: it is how Windows (and the next installer) recognises this app for upgrades and uninstall.
AppId={{60068E05-DA08-4D08-90A3-D51075A06D55}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher=echidistanti
AppPublisherURL=https://github.com/echidistanti/torchio
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
UninstallDisplayIcon={app}\{#MyAppExe}
SetupIconFile=..\crates\torchio\assets\icon.ico
UninstallDisplayName={#MyAppName}
OutputDir=output
OutputBaseFilename=torchio-{#MyAppVersion}-windows-x64-setup
Compression=lzma2/ultra
SolidCompression=yes
WizardStyle=modern
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "italian"; MessagesFile: "compiler:Languages\Italian.isl"

[CustomMessages]
english.RemoveDataPrompt=Also remove Torchio's settings?%n%nYour comics are never touched.
italian.RemoveDataPrompt=Rimuovere anche le impostazioni di Torchio?%n%nI tuoi fumetti non vengono mai toccati.

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SourceDir}\{#MyAppExe}"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\THIRDPARTY_LICENSES.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\third_party\*"; DestDir: "{app}\third_party"; Flags: ignoreversion recursesubdirs

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExe}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; Flags: nowait postinstall skipifsilent

[Code]
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  DataDir: String;
begin
  if CurUninstallStep <> usPostUninstall then Exit;
  DataDir := ExpandConstant('{userappdata}\torchio');
  if not DirExists(DataDir) then Exit;
  { A silent uninstall keeps the settings; an interactive one asks. }
  if UninstallSilent then Exit;
  if MsgBox(CustomMessage('RemoveDataPrompt'), mbConfirmation, MB_YESNO or MB_DEFBUTTON2) = IDYES then
  begin
    DeleteFile(DataDir + '\settings.json');
    { Removes the folder only when nothing else is left in it. }
    RemoveDir(DataDir);
  end;
end;
