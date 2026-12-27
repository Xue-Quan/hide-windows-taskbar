# Hide-Taskbar.ps1
# Hide the Windows taskbar AND install itself into the Windows Startup folder,
# so the taskbar stays hidden after every reboot until you restore it manually.
# 隐藏 Windows 任务栏，并把自己装进 Windows 启动文件夹，实现开机自动隐藏。
# 恢复任务栏：运行 Show-Taskbar.ps1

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

# 1) Hide the main taskbar
$main = [TaskbarHelper]::FindWindow("Shell_TrayWnd", $null)
if ($main -ne [IntPtr]::Zero) { [TaskbarHelper]::ShowWindow($main, $SW_HIDE) | Out-Null }

# 2) Hide the secondary-monitor taskbar (if any)
$sec = [TaskbarHelper]::FindWindow("Shell_SecondaryTrayWnd", $null)
if ($sec -ne [IntPtr]::Zero) { [TaskbarHelper]::ShowWindow($sec, $SW_HIDE) | Out-Null }

Write-Host "任务栏已隐藏。"

# 3) Install itself into the Startup folder (only on first manual run)
$startup = [Environment]::GetFolderPath('Startup')
$me = $MyInvocation.MyCommand.Path
$installedPath = Join-Path $startup 'Hide-Taskbar.ps1'

if ($me -ne $installedPath) {
    Copy-Item $me $startup -Force

    # A .cmd wrapper is needed because a bare .ps1 in Startup won't auto-run.
    $cmdFile = Join-Path $startup 'HideTaskbar.cmd'
    $cmdContent = '@echo off' + "`r`n" +
                  'powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "%~dp0Hide-Taskbar.ps1"'
    Set-Content -Path $cmdFile -Value $cmdContent -Encoding Default

    Write-Host "已设置开机自动隐藏（启动文件夹：$startup）"
}
