# Input variables from bat file
param(
    [string]$folderPath,
    [int]$daysAgo,
    [string]$keyWord
)


# Caluculate the target date string, if u are using date as a keyword to get files name
$targetDate = (Get-Date).AddDays(-$daysAgo)
$dateString = $targetDate.ToString("yyyyMMdd")


# Run Files Listing
Get-ChildItem -Path $folderPath -Recurse |
Where-Object { $_.Name -like "*$dateString*" -and -not $_.PSIsContainer } |
# Where-Object { $_.Name -like "*$keyWord*" -and -not $_.PSIsContainer } |
Select-Object Name, FullName, CreationTime, LastWriteTime |
Export-Csv -Path "$env:USERPROFILE\Documents\Algo\for_blog\Daily_Files_Check\Daily_Files_Check.csv" -NoTypeInformation -Append

Write-Host "File Listing Completed!"
Write-Host "Output save to: $env:USERPROFILE\Documents\Algo\for_blog\Daily_Files_Check\Daily_Files_Check.csv"








