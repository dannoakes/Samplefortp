# Remove files created in C:\recovery\oem\ to prevent use of SHIFT + F10 during Windows OOBE to launch elevated dommand prompt

# Define the files to be removed
$file1 = "C:\recovery\oem\CommonCustomizations.cmd"
$file2 = "C:\recovery\oem\DisableCMDRequest.TAG"
$file3 = "C:\recovery\oem\ResetConfig.xml"

# Define the log file path
$logFile = "C:\recovery\oem\ShiftF10OOBEMitigationRemoval_log.txt"

# Function to remove a file and log the result
function Remove-FileAndLog {
    param (
        [string]$filePath
    )
    
    if (Test-Path $filePath) {
        Remove-Item $filePath -Force
        if (-not (Test-Path $filePath)) {
            Add-Content -Path $logFile -Value "Successfully removed $filePath"
        } else {
            Add-Content -Path $logFile -Value "Failed to remove $filePath"
        }
    } else {
        Add-Content -Path $logFile -Value "$filePath does not exist"
    }
}

# Create or clear the log file
New-Item -Path $logFile -ItemType File -Force

# Remove the files and log the results
Remove-FileAndLog -filePath $file1
Remove-FileAndLog -filePath $file2
Remove-FileAndLog -filePath $file3