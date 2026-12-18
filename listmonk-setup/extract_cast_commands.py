#!/usr/bin/env python3
"""Extract the shell commands typed in an asciinema v2 recording.

Reads listmonk.cast and prints every command line that follows the shell prompt.
"""
import json
import re
import sys

cast_path = sys.argv[1] if len(sys.argv) > 1 else "listmonk.cast"
out_path = sys.argv[2] if len(sys.argv) > 2 else ""

ANSI = re.compile(r"\x1b\[[0-9;?]*[A-Za-z]|\x1b\][^\x07]*\x07|\x1b[=>]|\x1b\([A-Za-z0-9]")


def load_output(path):
    chunks = []
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        fh.readline()  # header
        for line in fh:
            line = line.strip()
            if not line:
                continue
            try:
                _t, kind, data = json.loads(line)
            except ValueError:
                continue
            if kind == "o":
                chunks.append(data)
    return "".join(chunks)


def strip_backspaces(text):
    res = []
    for ch in text:
        if ch == "\x08":
            if res:
                res.pop()
        else:
            res.append(ch)
    return "".join(res)


def main():
    txt = load_output(cast_path)
    plain = ANSI.sub("", txt)
    commands = []
    for line in plain.splitlines():
        if "$ " not in line:
            continue
        tail = line.split("$ ", 1)[1]
        cmd = strip_backspaces(tail).strip()
        if not cmd:
            continue
        if commands and commands[-1] == cmd:
            continue
        commands.append(cmd)

    text = "\n".join(commands) + "\n"
    if out_path:
        with open(out_path, "w", encoding="utf-8") as fh:
            fh.write(text)
        print(f"{len(commands)} commands written to {out_path}")
    else:
        sys.stdout.write(text)


if __name__ == "__main__":
    main()
