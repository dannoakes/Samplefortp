# Define paths
$disableCmdRequestPath = "C:\Windows\Setup\Scripts\DisableCMDRequest.TAG"
$oemRecoveryFolderPath = "C:\recovery\oem"
$oemDisableCmdRequestPath = "C:\recovery\oem\DisableCMDRequest.TAG"

# Function to create a file if it doesn't exist
function Create-FileIfNotExists {
    param (
        [string]$filePath
    )
    if (!(Test-Path $filePath)) {
        New-Item -ItemType File -Force -Path $filePath
    }
}

# Function to create a directory if it doesn't exist
function Create-DirectoryIfNotExists {
    param (
        [string]$directoryPath
    )
    if (!(Test-Path $directoryPath)) {
        New-Item -ItemType Directory -Force -Path $directoryPath
    }
}

# Create DisableCMDRequest.TAG in the setup scripts folder
Create-FileIfNotExists -filePath $disableCmdRequestPath

# Create OEM recovery folder and DisableCMDRequest.TAG in it
Create-DirectoryIfNotExists -directoryPath $oemRecoveryFolderPath
Create-FileIfNotExists -filePath $oemDisableCmdRequestPath

# Create enablecustomizations.cmd content
$content = @'
for /F "tokens=1,2,3 delims= " %%A in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\RecoveryEnvironment" /v TargetOS') DO SET TARGETOS=%%C
for /F "tokens=1 delims=\" %%A in ('Echo %TARGETOS%') DO SET TARGETOSDRIVE=%%A
if not exist "%TARGETOS%\Setup\Scripts\" mkdir "%TARGETOS%\Setup\Scripts"
copy "%TARGETOSDRIVE%\Recovery\OEM\DisableCMDRequest.TAG" "%TARGETOS%\Setup\Scripts\DisableCMDRequest.TAG" /y
'@