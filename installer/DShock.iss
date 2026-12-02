[Setup]
AppId={{52D954C4-DFB6-488F-BC80-21B75DDF0B06}
AppName=DShock
AppVersion={#BuildVersion}
VersionInfoVersion={#BuildVersion}
DefaultDirName={autopf}\DShock
DefaultGroupName=DShock
SetupIconFile=..\Assets\DShock-09.ico
UninstallDisplayIcon={app}\DShock.exe
DisableProgramGroupPage=yes
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.17763
CloseApplications=yes
RestartApplications=no
Compression=lzma2
SolidCompression=yes
OutputBaseFilename=DShock-Setup-x64
WizardStyle=modern

[Files]
Source: "{#PublishFolder}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#ViGEmInstaller}"; DestName: "DShock-ViGEmBus.exe"; Flags: dontcopy

[Icons]
Name: "{autoprograms}\DShock"; Filename: "{app}\DShock.exe"; Parameters: "--show"; WorkingDir: "{app}"

[Run]
Filename: "{app}\DShock.exe"; Parameters: "--show"; WorkingDir: "{app}"; Description: "Launch DShock"; Flags: nowait postinstall skipifsilent runasoriginaluser; Check: CanLaunchDShock

[Code]
const
  ViGEmServiceKey = 'SYSTEM\CurrentControlSet\Services\ViGEmBus';
  StartupKey = 'Software\Microsoft\Windows\CurrentVersion\Run';

var
  DriverNeedsRestart: Boolean;
  DriverReady: Boolean;
  UpdateForm: TSetupForm;
  UpdateProgress: TNewProgressBar;

function IsAutomaticUpdate: Boolean;
begin
  Result := ExpandConstant('{param:DSHOCKUPDATE|}') <> '';
end;

procedure ShowUpdateProgress;
var
  Title, CaptionLabel: TNewStaticText;
begin
  UpdateForm := CreateCustomForm(324, 108, True, True);
  UpdateForm.Caption := 'DShock';
  UpdateForm.BorderStyle := bsDialog;
  UpdateForm.BorderIcons := [];
  UpdateForm.Position := poScreenCenter;
  UpdateForm.Color := $191B20;

  Title := TNewStaticText.Create(UpdateForm);
  Title.Parent := UpdateForm;
  Title.Caption := 'Updating DShock';
  Title.Font.Color := clWhite;
  Title.Font.Size := 13;
  Title.Font.Style := [fsBold];
  Title.SetBounds(ScaleX(16), ScaleY(12), ScaleX(292), ScaleY(24));

  CaptionLabel := TNewStaticText.Create(UpdateForm);
  CaptionLabel.Parent := UpdateForm;
  CaptionLabel.Caption := 'DShock will reopen when the update is ready.';
  CaptionLabel.Font.Color := $D3CDCB;
  CaptionLabel.SetBounds(ScaleX(16), ScaleY(42), ScaleX(292), ScaleY(20));

  UpdateProgress := TNewProgressBar.Create(UpdateForm);
  UpdateProgress.Parent := UpdateForm;
  UpdateProgress.SetBounds(ScaleX(16), ScaleY(72), ScaleX(292), ScaleY(12));
  UpdateProgress.Max := 1000;
  UpdateForm.Show;
  UpdateForm.Update;
end;

procedure CurInstallProgressChanged(CurProgress, MaxProgress: Integer);
begin
  if Assigned(UpdateProgress) and (MaxProgress > 0) then
    UpdateProgress.Position := Round(1000.0 * CurProgress / MaxProgress);
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  Code, Attempt: Integer;
begin
  Result := '';
  if IsAutomaticUpdate then
  begin
    if not RegKeyExists(HKLM, ViGEmServiceKey) then
    begin
      Result := 'Install ViGEmBus first or run DShock Setup interactively to install it.';
      Exit;
    end;
    if not SaveStringToFile(ExpandConstant('{src}\setup.ready'), 'ready', False) then
    begin
      Result := 'DShock could not start the update.';
      Exit;
    end;
    for Attempt := 1 to 100 do
    begin
      if not CheckForMutexes('Local\DShock.Instance') then
        Break;
      Sleep(100);
    end;
    if CheckForMutexes('Local\DShock.Instance') then
    begin
      Result := 'DShock is still running. Quit it and try again.';
      Exit;
    end;
  end;

  if DriverNeedsRestart or RegKeyExists(HKLM, ViGEmServiceKey) then
    Exit;

  if WizardSilent then
  begin
    Result := 'Install ViGEmBus first or run DShock Setup interactively to install it.';
    Exit;
  end;

  if MsgBox('DShock needs the ViGEmBus driver. Install the bundled driver now?', mbConfirmation, MB_YESNO) <> IDYES then
  begin
    Result := 'DShock needs ViGEmBus. Install the driver to continue.';
    Exit;
  end;

  ExtractTemporaryFile('DShock-ViGEmBus.exe');
  if not Exec(ExpandConstant('{tmp}\DShock-ViGEmBus.exe'), '/norestart', '', SW_SHOWNORMAL, ewWaitUntilTerminated, Code) then
  begin
    Result := 'Could not start the ViGEmBus installer: ' + SysErrorMessage(Code);
    Exit;
  end;

  DriverNeedsRestart := (Code = 3010) or (Code = 1641);
  if not DriverNeedsRestart and ((Code <> 0) or not RegKeyExists(HKLM, ViGEmServiceKey)) then
    Result := 'ViGEmBus was not installed. Driver installer exit code: ' + IntToStr(Code) + '.';
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  Code: Integer;
begin
  if (CurStep = ssInstall) and IsAutomaticUpdate and
    (ExpandConstant('{param:DSHOCKUPDATEUI|}') = '1') then
    ShowUpdateProgress;

  if (CurStep = ssDone) and IsAutomaticUpdate then
  begin
    if Assigned(UpdateForm) then
      UpdateForm.Hide;
    if DriverReady and not DriverNeedsRestart then
      if not ExecAsOriginalUser(ExpandConstant('{app}\DShock.exe'),
        '--show --updated ' + ExpandConstant('{param:DSHOCKUPDATE|}'),
        ExpandConstant('{app}'), SW_SHOWNORMAL, ewNoWait, Code) then
        MsgBox('DShock was updated, but it could not reopen. Open DShock from the Start menu.',
          mbError, MB_OK);
  end;

  if (CurStep <> ssPostInstall) or DriverNeedsRestart then
    Exit;

  DriverReady := Exec(ExpandConstant('{app}\DShock.exe'), '--check-driver', ExpandConstant('{app}'),
    SW_HIDE, ewWaitUntilTerminated, Code) and (Code = 0);
  if not DriverReady then
    SuppressibleMsgBox('ViGEmBus is installed but DShock could not connect to it. Restart Windows, then launch DShock. If it still fails, repair ViGEmBus.',
      mbInformation, MB_OK, IDOK);
end;

function NeedRestart: Boolean;
begin
  Result := DriverNeedsRestart;
end;

function CanLaunchDShock: Boolean;
begin
  Result := DriverReady and not DriverNeedsRestart;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  Value: String;
begin
  if (CurUninstallStep = usPostUninstall) and RegQueryStringValue(HKCU, StartupKey, 'DShock', Value) then
    if CompareText(Value, '"' + ExpandConstant('{app}\DShock.exe') + '"') = 0 then
      RegDeleteValue(HKCU, StartupKey, 'DShock');
end;
