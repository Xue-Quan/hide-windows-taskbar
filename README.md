# Hide Windows Taskbar

Tiny PowerShell scripts to instantly hide or restore the Windows taskbar — no restart, no third-party tools.

## What it does

The Windows taskbar is just a window (class name `Shell_TrayWnd`). These scripts locate it and call `ShowWindow` with `SW_HIDE` or `SW_SHOW`.

## Files

| File               | Purpose                                     |
| ------------------ | ------------------------------------------- |
| `Hide-Taskbar.ps1` | Hide the taskbar (main + secondary monitor) |
| `Show-Taskbar.ps1` | Restore the taskbar                         |

## Usage

Hide:

```powershell
powershell -ExecutionPolicy Bypass -File .\Hide-Taskbar.ps1
```

Restore:

```powershell
powershell -ExecutionPolicy Bypass -File .\Show-Taskbar.ps1
```

## Notes

- Hiding is temporary: the taskbar returns after you sign out, restart, or restart Explorer.
- Works on Windows 10 and Windows 11.
