"""Patch payload.zip for stealth and rebrand: Gilla -> Jet"""
import zipfile, os, shutil

# extract payload
os.makedirs("_payload", exist_ok=True)
with zipfile.ZipFile("assets/payload.zip", "r") as z:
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
            (b"gilla-menu", b"jet--menu\x00"),
        ]
        for old, new in patches:
            idx = data.find(old)
            if idx >= 0:
                padded = new.ljust(len(old), b'\x00')[:len(old)]
                data[idx:idx+len(old)] = padded
                print(f"  .so patched '{old.decode(errors='replace')}' at 0x{idx:x}")

        with open(new_path, "wb") as f:
            f.write(data)
        os.remove(so_path)
        print(f"renamed {fn} -> {new_name}")

# --- 3. patch shell scripts ---
for fn in ["control.sh", "launch.sh", "listener.sh", "deploy.sh", "boot.sh"]:
    p = os.path.join("_payload", fn)
    if os.path.exists(p):
        txt = open(p).read()
        txt = txt.replace("frida-inject", "jet-runtime")
        txt = txt.replace("gilla-launcher", "jet-launcher")
        txt = txt.replace("gilla-menu", "jet-menu")
        txt = txt.replace("libgillamenu", "libjetmenu")
        open(p, "w").write(txt)
        print(f"  patched {fn}")

# --- 4. patch menu.js ---
mjs = os.path.join("_payload", "menu.js")
if os.path.exists(mjs):
    txt = open(mjs).read()
    txt = txt.replace("gilla-menu", "jet-menu")
    txt = txt.replace("[gilla-ondevice]", "[jet-ondevice]")
    open(mjs, "w").write(txt)
    print("  patched menu.js")

# --- 5. repack ---
os.remove("assets/payload.zip")
with zipfile.ZipFile("assets/payload.zip", "w", zipfile.ZIP_STORED) as z:
    for fn in os.listdir("_payload"):
        z.write(os.path.join("_payload", fn), fn)
        print(f"  packed {fn}")
shutil.rmtree("_payload")
print("payload.zip repacked")
