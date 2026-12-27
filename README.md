# Hide Windows Taskbar · 隐藏 Windows 任务栏

Tiny PowerShell scripts to instantly hide or restore the Windows taskbar — no restart, no third-party tools.

两个极简的 PowerShell 脚本，一键隐藏或恢复 Windows 任务栏 —— 无需重启、无需第三方软件。

## What it does · 原理

The Windows taskbar is just a window (class name `Shell_TrayWnd`). These scripts locate it and call `ShowWindow` with `SW_HIDE` or `SW_SHOW`.

Windows 任务栏本质是一个窗口（类名 `Shell_TrayWnd`）。脚本找到这个窗口，调用 `ShowWindow` 用 `SW_HIDE` / `SW_SHOW` 把它隐藏或显示。

## Files · 文件

| File 文件          | Purpose 用途                                                        |
| ------------------ | ------------------------------------------------------------------- |
| `Hide-Taskbar.ps1` | Hide the taskbar + auto-hide on startup · 隐藏任务栏并设置开机自动隐藏 |
| `Show-Taskbar.ps1` | Restore the taskbar · 恢复任务栏                                    |

## Usage · 用法

Hide · 隐藏（运行一次会自动装进启动文件夹，实现开机自动隐藏）：

```powershell
powershell -ExecutionPolicy Bypass -File .\Hide-Taskbar.ps1
```

Restore · 恢复：

```powershell
powershell -ExecutionPolicy Bypass -File .\Show-Taskbar.ps1
```

## Auto-hide on startup · 开机自动隐藏

Run `Hide-Taskbar.ps1` once and it will copy itself into the Windows Startup folder (`shell:startup`), so the taskbar stays hidden after every reboot until you manually restore it.

运行一次 `Hide-Taskbar.ps1`，它就会把自己装进 Windows 启动文件夹（`shell:startup`），之后每次开机任务栏都保持隐藏，直到你手动恢复。

## Notes · 说明

- Hiding is temporary by itself: the taskbar returns after you restart Explorer. The startup auto-hide keeps it hidden across reboots.
  单纯隐藏是临时的（重启资源管理器会恢复）；靠启动文件夹的自启动项，才能让它在重启后保持隐藏。
- Works on Windows 10 and Windows 11.
  支持 Windows 10 和 Windows 11。
