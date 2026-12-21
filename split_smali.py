#!/usr/bin/env python3
"""Split multi-class smali files into one file per class."""
import os, re

smali_dir = "apk_project/smali/com/gilla/launcher"

for fname in os.listdir(smali_dir):
    if not fname.endswith(".smali"):
        continue
    path = os.path.join(smali_dir, fname)
    with open(path, "r") as f:
        content = f.read()

    # find all .class directives
    classes = list(re.finditer(r'^\.class ', content, re.MULTILINE))
    if len(classes) <= 1:
        continue

    print(f"splitting {fname}: {len(classes)} classes")
    base = fname.replace(".smali", "")

    for i, match in enumerate(classes):
        start = match.start()
        end = classes[i + 1].start() if i + 1 < len(classes) else len(content)
        chunk = content[start:end].rstrip() + "\n"

        # extract class name for filename
        class_line = chunk.split("\n")[0]
        m = re.search(r'L[^;]+/([^;/]+);', class_line)
        if m:
            out_name = m.group(1) + ".smali"
        else:
            out_name = f"{base}_{i}.smali"

        out_path = os.path.join(smali_dir, out_name)
        with open(out_path, "w") as f:
            f.write(chunk)
        print(f"  wrote {out_name}")

    # remove original if it was split
    os.remove(path)
    print(f"  removed original {fname}")

print("split complete")
