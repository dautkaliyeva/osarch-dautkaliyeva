# Lab 8 – Bandit 0–12, and my first bash script
Student: Diana · Date: 13.12.2026

## Levels

| Level | Command | Reasoning (one sentence) |
|-------|---------|--------------------------|
| 0 → 1 | `cat readme` | The password is in a file called readme in the home folder. |
| 1 → 2 | `cat ./-` | The file is named `-`, so the `./` prefix tells cat it's a filename, not a flag. |
| 2 → 3 | `cat "./--spaces in this filename--"` | The filename contains spaces, so it must be enclosed in quotes. |
| 3 → 4 | `ls -la` then `cat ./...Hiding-From-You` | The `-a` flag in `ls` shows hidden files that start with a dot. |
| 4 → 5 | `file ./*` then `cat ./-file07` | The `file` command identifies the type; we need the ASCII text file. |
| 5 → 6 | `find . -type f -size 1033c ! -executable -readable` | find searches for a file of exactly 1033 bytes that is not executable. |
| 6 → 7 | `find / -user bandit7 -group bandit6 -size 33c 2>/dev/null` | We search the system for a 33-byte file owned by bandit7, hiding errors. |
| 7 → 8 | `grep "millionth" data.txt` | grep searches for the specific string "millionth" in the file. |
| 8 → 9 | `sort data.txt \| uniq -u` | sort arranges lines, and uniq -u filters out everything except the unique line. |
| 9 → 10 | `strings data.txt \| grep "==="` | strings extracts readable text, and grep finds the lines with `===`. |
| 10 → 11 | `base64 -d data.txt` | The file is encoded in Base64, and the `-d` flag decodes it. |
| 11 → 12 | `cat data.txt \| tr 'A-Za-z' 'N-ZA-Mn-za-m'` | The file is encrypted with ROT13, and tr translates the characters back. |
| 12 → 13 | `xxd -r data.txt > data` then sequential decompression | The file is a hex dump compressed multiple times; we unpack it step by step. |

## The script

The script `bandit.sh` accepts a level number, validates it, and connects via SSH. It replaces manually typing the `ssh ... -p 2220` command. It performs three checks: exactly one argument, a numeric format, and proper SSH connection.

## What did not work the first time

When trying to unpack level 12, I tried using the `gzip` command directly on the file without renaming it to `.gz` first. The error taught me that gzip requires the file extension to recognize the format, so I had to rename it first.

## Evidence

- `evidence/script-run-level-5.txt` – the script connecting as bandit5
- `evidence/script-run-no-argument.txt` – the refusal and its exit code
- `evidence/shellcheck-clean.txt` – ShellCheck with no findings

