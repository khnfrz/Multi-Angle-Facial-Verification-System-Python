[Setup]
AppName=Multi-Angle Facial Verification System
AppVersion=1.0
AppPublisher=Biometric Solutions Engineering
AppCopyright=2026 Biometric Solutions Engineering

PrivilegesRequired=admin
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64

DefaultDirName={commonpf64}\Multi-Angle Facial Verification System
DefaultGroupName=Multi-Angle Facial Verification System
AllowNoIcons=yes

OutputDir={userdesktop}
OutputBaseFilename=MultiAngle_FacialVerification_Setup
Compression=lzma2/max
SolidCompression=yes


[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Messages]
WelcomeLabel1=Welcome to the Multi-Angle Facial Verification System Setup Wizard
WelcomeLabel2=This installer initializes your high-performance camera interfaces, structural spatial mapping datasets, and proximity-ranking engines.%n%nClick Next to configure your installation paths, download assets from GitHub, and set up your Python environment variables.

[Files]
; dependency.bat is placed in {app} to run quietly during setup
Source: "dependencies.bat"; DestDir: "{app}"; Flags: ignoreversion

[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Additional shortcuts:"

[Icons]
; FIXED: Changed IconFilename to look inside the Git directory where files are downloaded.
; FIXED: Changed WorkingDir to match the Git directory so Streamlit executes cleanly.
Name: "{userdesktop}\Run Facial Verification System"; \
     Filename: "cmd.exe"; \
     Parameters: "/k ""cd /d ""{code:GetGitDir}"" && python -m streamlit run app.py"""; \
     WorkingDir: "{code:GetGitDir}"; \
     IconFilename: "{code:GetGitDir}\app_icon.ico"; \
     IconIndex: 0; \
     Comment: "Launches the Multi-Angle Biometric Interface"; \
     Tasks: desktopicon

[Run]
; Passes the Git user choice directory as the target directory parameter %1 to the batch script
Filename: "{app}\dependencies.bat"; Parameters: """{code:GetGitDir}"""; StatusMsg: "Downloading repository from GitHub and processing backend libraries (this may take a few minutes)..."; Flags: runhidden
Filename: "cmd.exe"; Parameters: "/k ""cd /d ""{code:GetGitDir}"" && python -m streamlit run app.py"""; Description: "Launch Multi-Angle Facial Verification System now"; Flags: postinstall nowait skipifsilent

[Code]
var
  GitDirPage: TInputDirWizardPage;

procedure InitializeWizard;
begin
  GitDirPage := CreateInputDirPage(wpSelectDir,
    'Select Git Repository Location', 'Where should the live GitHub project files be downloaded?',
    'Select the folder where the facial recognition files and code matrices will be saved, then click Next.',
    False, 'Multi-Angle Facial Verification Git Files');

  GitDirPage.Add('Choose path:');
  GitDirPage.Values[0] := ExpandConstant('{userdocs}\MultiAngleFacialVerification');
end;

function GetGitDir(Param: String): String;
begin
  Result := GitDirPage.Values[0];
end;