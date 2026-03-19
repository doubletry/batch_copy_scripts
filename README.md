# batch_copy_scripts

A collection of batch copy scripts for Windows.

---

## batch_copy.bat

A Windows CMD batch script that opens a file-picker dialog and copies the chosen file **2000 times** in the same directory.

### Usage

1. Double-click `batch_copy.bat`, or run it from a Command Prompt:
   ```
   batch_copy.bat
   ```
2. A system file-open dialog will appear. Select the file you want to copy and click **Open**.
3. The script will create 2000 copies alongside the original file, named:
   ```
   filename_copy_1.ext
   filename_copy_2.ext
   ...
   filename_copy_2000.ext
   ```
4. Progress is printed every 500 files. Press any key to exit when done.

### Requirements

- Windows 7 / 8 / 10 / 11
- PowerShell (built into Windows — used to display the file-picker dialog)

### Notes

- The script is ASCII-only and works correctly regardless of the Windows system code page (including Chinese GBK/CP936 systems).
- If any copies fail (e.g., insufficient disk space) the script counts and reports the number of failures at the end.

