# Hide Windows Taskbar · 隐藏 Windows 任务栏

Tiny PowerShell scripts to instantly hide or restore the Windows taskbar — no restart, no third-party tools.

两个极简的 PowerShell 脚本，一键隐藏或恢复 Windows 任务栏 —— 无需重启、无需第三方软件。

## What it does · 原理

The Windows taskbar is just a window (class name `Shell_TrayWnd`). These scripts locate it and call `ShowWindow` with `SW_HIDE` or `SW_SHOW`.

Windows 任务栏本质是一个窗口（类名 `Shell_TrayWnd`）。脚本找到这个窗口，调用 `ShowWindow` 用 `SW_HIDE` / `SW_SHOW` 把它隐藏或显示。

## Files · 文件

| File 文件          | Purpose 用途                                            |
| ------------------ | ------------------------------------------------------- |
| `Hide-Taskbar.ps1` | Hide the taskbar · 隐藏任务栏（主屏 + 副屏）            |
| `Show-Taskbar.ps1` | Restore the taskbar · 恢复任务栏                        |

## Usage · 用法

Hide · 隐藏：

```powershell
powershell -ExecutionPolicy Bypass -File .\Hide-Taskbar.ps1
```

Restore · 恢复：

```powershell
powershell -ExecutionPolicy Bypass -File .\Show-Taskbar.ps1
```

## Notes · 说明

- Hiding is temporary: the taskbar returns after you sign out, restart, or restart Explorer.
  隐藏是临时的：注销、重启或重启资源管理器后，任务栏会恢复。
- Works on Windows 10 and Windows 11.
  支持 Windows 10 和 Windows 11。
