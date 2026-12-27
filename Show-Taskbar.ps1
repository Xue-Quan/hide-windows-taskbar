# Restore (show) the Windows taskbar (main + secondary monitors).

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

$SW_SHOW = 5

$main = [TaskbarHelper]::FindWindow("Shell_TrayWnd", $null)
if ($main -ne [IntPtr]::Zero) {
    [TaskbarHelper]::ShowWindow($main, $SW_SHOW) | Out-Null
    Write-Host "Main taskbar restored."
} else {
    Write-Host "Main taskbar window not found."
}

$sec = [TaskbarHelper]::FindWindow("Shell_SecondaryTrayWnd", $null)
if ($sec -ne [IntPtr]::Zero) {
    [TaskbarHelper]::ShowWindow($sec, $SW_SHOW) | Out-Null
    Write-Host "Secondary taskbar restored."
}
