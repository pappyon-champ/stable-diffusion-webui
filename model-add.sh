#!/usr/bin/env bash

WEBUI_DIR="$HOME/stable-diffusion-webui"

if [ $# -lt 2 ]; then
  echo "使い方:"
  echo "  $0 [checkpoint|lora|vae] [CivitaiダウンロードURL]"
  echo ""
  echo "例:"
  echo "  $0 checkpoint https://civitai.com/api/download/models/123456"
  exit 1
fi

TYPE=$1
URL=$2

case "$TYPE" in
  checkpoint)
    DEST="$WEBUI_DIR/models/Stable-diffusion"
    ;;
  lora)
    DEST="$WEBUI_DIR/models/Lora"
    ;;
  vae)
    DEST="$WEBUI_DIR/models/VAE"
    ;;
  *)
    echo "❌ タイプは checkpoint / lora / vae"
    exit 1
    ;;
esac

mkdir -p "$DEST"
cd "$DEST" || exit 1

echo "📁 保存先: $DEST"
echo "⬇ ダウンロード中（ファイル名は自動取得）..."

curl -L -J -O --fail "$URL"

if [ $? -eq 0 ]; then
  echo "✅ ダウンロード完了！"
  echo "👉 WebUIでモデル更新ボタン（🔄）を押してね"
else
  echo "❌ ダウンロード失敗。URLやログイン制限を確認してね"
fi
