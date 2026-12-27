# Hide the Windows taskbar (main + secondary monitors).
# Usage:  run without arguments to HIDE;  run with "show" to RESTORE.

if (-not ("TaskbarHelper" -as [type])) {
    Add-Type @"
using System;
using System.Runtime.InteropServices;
public class TaskbarHelper {
    [DllImport("user32.dll")] public static extern IntPtr FindWindow(string lpClassName, string lpWindowName);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
}
"@
}

$SW_HIDE = 0
$SW_SHOW = 5

$mode = if ($args.Count -gt 0 -and $args[0] -eq "show") { $SW_SHOW } else { $SW_HIDE }
$action = if ($mode -eq $SW_HIDE) { "hidden" } else { "restored" }

$main = [TaskbarHelper]::FindWindow("Shell_TrayWnd", $null)
if ($main -ne [IntPtr]::Zero) {
    [TaskbarHelper]::ShowWindow($main, $mode) | Out-Null
    Write-Host "Main taskbar $action."
} else {
    Write-Host "Main taskbar window not found."
}

$sec = [TaskbarHelper]::FindWindow("Shell_SecondaryTrayWnd", $null)
if ($sec -ne [IntPtr]::Zero) {
    [TaskbarHelper]::ShowWindow($sec, $mode) | Out-Null
    Write-Host "Secondary taskbar $action."
}
