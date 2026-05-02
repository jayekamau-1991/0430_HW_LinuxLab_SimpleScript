# 0430_HW_LinuxLab_SimpleScript

## Description

This repository contains a bash shell script (`myscript.sh`) that performs a 
simple file backup demonstration. The script creates a sample file, copies 
it into a backup folder, and reports on the backup using a variety of 
Linux commands.

## How to Run

1. Make the script executable: `chmod +x myscript.sh`
2. Run the script: `./myscript.sh`

## Linux Commands Used

### `echo`
**What it does:** Prints text to the terminal.  
**Why I used it:** To announce script progress and label output sections so the user can follow what the script is doing.

### `date`
**What it does:** Prints the current date and time.  
**Why I used it:** To timestamp the backup run, so logs show when the script was executed.

### `whoami`
**What it does:** Prints the username of the current user.  
**Why I used it:** To record who ran the backup, useful for auditing.

### `hostname`
**What it does:** Prints the name of the machine.  
**Why I used it:** To record which computer ran the backup, useful when scripts run across multiple machines.

### `pwd`
**What it does:** Prints the full path of the current working directory.  
**Why I used it:** To log where the script ran from, helpful for debugging path issues.

### `mkdir`
**What it does:** Creates a new directory.  
**Why I used it:** To create the `backup_folder` that will hold the copied files.

### `touch`
**What it does:** Creates a new empty file.  
**Why I used it:** To generate `sample_file.txt` so the script has a file to back up.

### `>` (redirection)
**What it does:** Redirects the output of a command into a file, overwriting it.  
**Why I used it:** To write text content into `sample_file.txt`.

### `cp`
**What it does:** Copies a file from one location to another.  
**Why I used it:** To copy `sample_file.txt` into the `backup_folder` — the actual backup step.

### `ls -la`
**What it does:** Lists directory contents in long format, including hidden files.  
**Why I used it:** To verify the file was successfully copied into the backup folder.

### `cat`
**What it does:** Prints the contents of a file to the screen.  
**Why I used it:** To confirm that the backed-up file's contents survived the copy intact.

### `wc -l`
**What it does:** Counts the number of lines in a file.  
**Why I used it:** To verify the backed-up file has the expected line count, a basic integrity check.

### `du -sh`
**What it does:** Shows disk usage of a folder in a human-readable summary.  
**Why I used it:** To log the size of the backup, useful for tracking backup growth over time.

### `find`
**What it does:** Searches for files or directories matching specified criteria.  
**Why I used it:** To confirm the `backup_folder` was created where expected.

### `chmod +x`
**What it does:** Adds execute permission to a file.  
**Why I used it:** I wanted my script's output to show exactly when it ran, so if I run it multiple times I can tell the runs apart.

## What I Learned
While building this script, I learned:
- The shebang line which is (`#!/bin/bash`) tells the system which interpreter to use to run the file.
- Shell scripts are not executable by default — I have to use `chmod +x` to flip the execute permission on.
- The `>` redirect overwrites a file, while `>>` appends. I used `>` here because I wanted a fresh file for each run.
- `mkdir` will show an error if the folder already exists — to avoid that, you'd use `mkdir -p`.
- Commands like `wc` and `du` are most useful when combined with flags (`-l`, `-sh`) that change what they output.

## Challenges I Hit
- I initially named my GitHub repo `0420` instead of `0430` and had to rename it before I could clone successfully.
- I learned that `mkdir` won't create nested folders unless you add the `-p` flag — useful when you need to make a folder inside a folder that doesn't exist yet.

## What I'd Improve Next Time
- Use `mkdir -p backup_folder` so the script can be re-run without errors.
- Add a timestamp to the backup folder name (like `backup_folder_2026-05-02`) so each run creates a separate backup instead of overwriting.
- Add error handling so the script stops if a step fails (using `set -e` at the top).

---
**Author:** Jermaine Kamau  
**Date:** May 2, 2026  
**Class:** Cloud Foundations — TheoWAF

