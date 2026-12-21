#!/usr/bin/env python3
"""Patch MainActivity.smali: rebrand colors, strings, bypass signature check."""
import os, re

smali_dir = "apk_project/smali/com/gilla/launcher"
main_path = os.path.join(smali_dir, "MainActivity.smali")

with open(main_path, "r") as f:
    content = f.read()

# fix apktool.yml
with open("apk_project/apktool.yml", "w") as f:
    f.write("""apkFileName: JettsGillaMods.apk
compressionType: false
doNotCompress:
- assets/payload.zip
isFrameworkApk: false
packageInfo:
  forcedPackageId: '127'
  renameManifestPackage: null
sdkInfo:
  minSdkVersion: '29'
  targetSdkVersion: '34'
sharedLibrary: false
unknownFiles: {}
usesFramework:
  ids:
  - 1
  tag: null
versionInfo:
  versionCode: '21'
  versionName: '2.9'
""")

# fix strings.xml
os.makedirs("apk_project/res/values", exist_ok=True)
with open("apk_project/res/values/strings.xml", "w") as f:
    f.write("""<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="app_name">Jett\\'s Gilla Mods</string>
</resources>
""")

# color patches in clinit
clinit_match = re.search(r'(\.method static constructor <clinit>\(\)V.*?\.end method)', content, re.DOTALL)
if not clinit_match:
    print("ERROR: clinit not found")
    exit(1)

clinit = clinit_match.group(1)
orig_clinit = clinit

clinit = re.sub(r'const/16 v0, 0xa\s+const/16 v1, 0xe\s+const/16 v2, 0x14',
    'const/16 v0, 0x12\n\n    const/16 v1, 0x12\n\n    const/16 v2, 0x12', clinit)
clinit = re.sub(r'const/16 v1, 0x66\s+const/16 v2, 0xff\s+const/16 v0, 0x8c',
    'const/16 v1, 0xb4\n\n    const/16 v2, 0xb4\n\n    const/16 v0, 0xb4', clinit)
clinit = re.sub(r'const/16 v2, 0x14\s+const/16 v0, 0x1b\s+const/16 v1, 0x24',
    'const/16 v2, 0x1e\n\n    const/16 v0, 0x1e\n\n    const/16 v1, 0x1e', clinit)
clinit = re.sub(r'const/16 v3, 0xe8\s+const/16 v0, 0xee\s+const/16 v1, 0xf5',
    'const/16 v3, 0xdc\n\n    const/16 v0, 0xdc\n\n    const/16 v1, 0xdc', clinit)
clinit = re.sub(r'const/16 v3, 0x96\s+const/16 v0, 0xa5\s+const/16 v1, 0xb4',
    'const/16 v3, 0x78\n\n    const/16 v0, 0x78\n\n    const/16 v1, 0x78', clinit)
clinit = re.sub(r'const/16 v2, 0xff\s+const/16 v0, 0xc4\s+const/16 v1, 0x5c',
    'const/16 v2, 0xc8\n\n    const/16 v0, 0xc8\n\n    const/16 v1, 0xc8', clinit)

content = content.replace(orig_clinit, clinit)
print("colors patched")

# string replacements
replacements = [
    ('"Gilla Mod"', '"Jett\'s Gilla Mods \\ud83e\\udd2f"'),
    ('"Root required  \\u2022  Gilla 507154  \\u2022  no PC needed"', '"Gilla MODDED BY JETT \\u2022 Root required"'),
    ('"LAUNCH GILLA MOD"', '"LAUNCH GILLA MODDED BY JETT"'),
    ('"Gilla Mod is starting! Put the helper away and wait for GillaOS to log in."', '"Jett\'s Gilla Mods is starting!..."'),
    ('"GillaMod"', '"JettsGillaMods"'),
    ('"Root required - allow Gilla Mod in SukiSU"', '"Root required - allow Jett\'s Gilla Mods in SukiSU"'),
]
for old, new in replacements:
    if old in content:
        content = content.replace(old, new)
        print(f"  replaced: {old[:40]}...")
    else:
        print(f"  NOT FOUND: {old[:40]}...")

# signature bypass
sig_pattern = re.compile(r'\.method private signatureProblem\(\)Ljava/lang/String;.*?\.end method', re.DOTALL)
sig_replacement = """.method private signatureProblem()Ljava/lang/String;
    .registers 2
    const/4 v0, 0x0
    return-object v0
.end method"""
if sig_pattern.search(content):
    content = sig_pattern.sub(sig_replacement, content)
    print("signatureProblem() bypassed")

with open(main_path, "w") as f:
    f.write(content)
print("all patches applied")
