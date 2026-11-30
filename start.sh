#!/usr/bin/env sh
# Compila r-name (release) y deja el binario en dist/. No instala nada en el PATH.
set -eu

DIR="$(cd "$(dirname "$0")" && pwd)"
case "$(uname -s 2>/dev/null || echo unknown)" in
    MINGW* | MSYS* | CYGWIN*) BIN_NAME="r-name.exe" ;;
    *) BIN_NAME="r-name" ;;
esac
BIN="$DIR/dist/$BIN_NAME"
SRC="$DIR/target/release/r-name"
case "$BIN_NAME" in
    *.exe) SRC="$SRC.exe" ;;
esac

cd "$DIR"

echo "· compilando (release)…"
cargo build --release

mkdir -p "$DIR/dist"
cp "$SRC" "$BIN"
chmod +x "$BIN" 2>/dev/null || true
chmod +x "$DIR/start" 2>/dev/null || true

echo "✓ listo. Usá:  ./start        (menú interactivo)"
echo "             ./start --set     (renombrado directo por temporada desde .env, sin preguntar)"
