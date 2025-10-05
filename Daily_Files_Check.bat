@echo off

:: set folderPath="\\VDWAAPB03\c\Live_Data\Prices

set FolderPath="C:\Users\deadw\Documents\Algo\for_blog"
set daysAgo=1
set keyWord="Python"

powershell.exe -ExecutionPolicy Bypass -File "%USERPROFILE%\Documents\Algo\for_blog\Daily_Files_Check\Daily_Files_Check.ps1" -folderPath %folderPath% -daysAgo %daysAgo% -keyWord %keyWord%

pause