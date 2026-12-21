"""Patch payload.zip for stealth and rebrand: Gilla -> Jet"""
import zipfile, os, shutil

# extract payload
os.makedirs("_payload", exist_ok=True)
with zipfile.ZipFile("resources/assets/payload.zip", "r") as z:
    z.extractall("_payload")

# --- 1. rename frida-inject -> jet-runtime ---
if os.path.exists("_payload/frida-inject"):
    os.rename("_payload/frida-inject", "_payload/jet-runtime")
    print("renamed frida-inject -> jet-runtime")

# --- 2. rename libgillamenu-*.so -> libjetmenu-*.so + binary patch ---
for fn in os.listdir("_payload"):
    if fn.startswith("libgillamenu") and fn.endswith(".so"):
        new_name = fn.replace("libgillamenu", "libjetmenu")
        so_path = os.path.join("_payload", fn)
        new_path = os.path.join("_payload", new_name)

        with open(so_path, "rb") as f:
            data = bytearray(f.read())

        patches = [
            (b"Tiramisu | GILLA", b"Tiramisu | JET\x00\x00"),
            (b"GILLA animated menu", b"JET\x00\x00 animated menu"),
            (b"gilla_openxr", b"jet___openxr\x00"),
            (b"gilla_quest_controller", b"jet___quest_controller"),
            (b"gilla_animated_menu", b"jet___animated_menu"),
        ]
        for old, new in patches:
            idx = data.find(old)
            if idx >= 0:
                padded = new.ljust(len(old), b'\x00')[:len(old)]
                data[idx:idx+len(old)] = padded
                print(f"  .so patched '{old.decode(errors='replace')}' at 0x{idx:x}")

        # patch all "gilla-menu" -> "jet--menu\x00"
        needle = b"gilla-menu"
        repl = b"jet--menu\x00"
        pos = 0
        while True:
            idx = data.find(needle, pos)
            if idx < 0: break
            data[idx:idx+len(needle)] = repl
            print(f"  .so patched 'gilla-menu' at 0x{idx:x}")
            pos = idx + len(needle)

        with open(so_path, "wb") as f:
            f.write(data)
        os.rename(so_path, new_path)
        print(f"renamed {fn} -> {new_name}")

# --- 3. patch shell scripts ---
script_replacements = [
    ("/data/adb/gilla", "/data/adb/jet"),
    ("frida-inject", "jet-runtime"),
    ("Gilla Mod", "Jet Menu"),
    ("Gilla mod", "Jet Menu"),
    ("gilla-launcher.sh", "jet-launcher.sh"),
    ("libgillamenu", "libjetmenu"),
    ("gilla-menu", "jet-menu"),
    ("gilla_mod", "jet_menu"),
    ("gilla-ondevice", "jet-ondevice"),
    ("Gilla integrity", "Jet integrity"),
]
for fn in ["boot.sh", "control.sh", "launch.sh", "listener.sh", "deploy.sh"]:
    path = os.path.join("_payload", fn)
    if not os.path.exists(path): continue
    with open(path) as f:
        c = f.read()
    for old, new in script_replacements:
        c = c.replace(old, new)
    c = c.replace("GillaOS", "JetOS")
    c = c.replace("modded Gilla", "modded game")
    with open(path, "w") as f:
        f.write(c)
    print(f"patched {fn}")

# --- 4. patch menu.js ---
menu_path = "_payload/menu.js"
if os.path.exists(menu_path):
    with open(menu_path) as f:
        js = f.read()
    js_replacements = [
        ("gilla-menu", "jet-menu"),
        ("gilla-ondevice", "jet-ondevice"),
        ("libgillamenu", "libjetmenu"),
        ("GillaOS", "JetOS"),
    ]
    for old, new in js_replacements:
        js = js.replace(old, new)
    with open(menu_path, "w") as f:
        f.write(js)
    print(f"patched menu.js ({len(js)} bytes)")

# --- 5. repack payload.zip ---
with zipfile.ZipFile("resources/assets/payload.zip", "w", zipfile.ZIP_DEFLATED) as z:
    for fn in sorted(os.listdir("_payload")):
        z.write(os.path.join("_payload", fn), fn)
        print(f"  packed {fn}")
shutil.rmtree("_payload")
print("payload.zip repacked")
