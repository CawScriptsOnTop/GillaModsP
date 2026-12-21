"""Patch smali files for stealth: rename frida/gilla references"""
import os

smali_dir = "smali/com/jet/menu"
replacements = [
    ("/data/adb/gilla", "/data/adb/jet"),
    ("frida-inject", "jet-runtime"),
    ("gilla-launcher.sh", "jet-launcher.sh"),
    ("libgillamenu", "libjetmenu"),
    ("gilla-menu", "jet-menu"),
    ("Gilla Mod", "Jet Menu"),
]
patched = 0
for fn in os.listdir(smali_dir):
    if not fn.endswith(".smali"): continue
    path = os.path.join(smali_dir, fn)
    with open(path) as f:
        c = f.read()
    orig = c
    for old, new in replacements:
        c = c.replace(old, new)
    if c != orig:
        with open(path, "w") as f:
            f.write(c)
        patched += 1
        print(f"stealth-patched {fn}")
print(f"total smali stealth patches: {patched}")
