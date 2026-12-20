#!/bin/bash
# Jett's Gilla Mods — build script
# run from inside this folder: bash build_apk.sh
# needs: java 8+

set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
JAR="$DIR/apktool.jar"
OUT="$DIR/JettsGillaMods.apk"
SIGNED="$DIR/JettsGillaMods-signed.apk"
KEYSTORE="$DIR/debug.keystore"

echo "[1/3] building apk..."
java -jar "$JAR" b "$DIR" -o "$OUT"

echo "[2/3] generating debug keystore..."
if [ ! -f "$KEYSTORE" ]; then
    keytool -genkey -v -keystore "$KEYSTORE" \
        -alias androiddebugkey -keyalg RSA -keysize 2048 \
        -validity 10000 -storepass android -keypass android \
        -dname "CN=Debug,OU=Debug,O=Debug,L=Debug,S=Debug,C=US"
fi

echo "[3/3] signing apk..."
jarsigner -verbose -sigalg SHA1withRSA -digestalg SHA1 \
    -keystore "$KEYSTORE" -storepass android -keypass android \
    "$OUT" androiddebugkey

# zipalign if available
if command -v zipalign &>/dev/null; then
    zipalign -v 4 "$OUT" "$SIGNED"
    echo "done: $SIGNED"
else
    cp "$OUT" "$SIGNED"
    echo "done: $SIGNED (no zipalign — works fine without it)"
fi
