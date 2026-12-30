# File Shredder

**J and J Group — by Nahiyan Islam Joy**

Shred files securely without installing shredder apps! A simple Windows PowerShell tool that permanently destroys files and folders with a 32-pass shredding routine.

[![File Shredder](https://i.postimg.cc/QBCxwsh7/Messenger-creation-9620F874-A54A-46A1-9F46-A395003950FF.jpg)](https://postimg.cc/QBCxwsh7)

🌐 **Website / full instructions:** https://thejsurfer.github.io/file-shredder/

---

## ⚡ Quick Start (PowerShell)

Open PowerShell and run this one command:

```powershell
irm https://raw.githubusercontent.com/TheJSurfer/file-shredder/main/install.ps1 | iex
```

This downloads `file-shredder.ps1` to `%LOCALAPPDATA%\file-shredder` and starts it right away. Run the command again any time to get the latest version.

---

## Features

- Completely free and easy to use
- No installation required
- Shreds single files or whole folders
- 32-pass shredding routine
- Confirmation step before anything is destroyed
- Interactive and beginner-friendly

---

## How to Use

1. Run the Quick Start command above
2. Type `file` to shred one file, or `folder` to shred a whole folder
3. Enter the **full path** of the file or folder
4. Type `ok` to confirm

That’s it! The tool shreds the target and shows “Mission Complete” when it is done.

---
## Example

Type 'file' or 'folder': file

Enter full path: C:\Users\Saiful\Desktop\secret.docx

Type 'ok' to proceed: ok

---

## ⚠️ Warning

- Shredding is **irreversible**. Shredded files and folders cannot be recovered.
- Double-check the path before typing `ok`, especially in folder mode, which shreds everything inside the folder.
- Make a backup first if you are not 100% sure.

---

## Requirements

- Windows 10 / 11
- PowerShell (already included in Windows)

---

## Disclaimer

This tool is provided for educational and personal use only.  
Use it responsibly. The developer is not responsible for any misuse or data loss.

---

## Author

**Nahiyan Islam Joy** (J and J Group)
