#!/usr/bin/env bash
# 把資料夾裡的 scene*.mp4 依檔名順序接成一支影片（含聲音）
# 用法：./scripts/stitch.sh [影片資料夾=.] [輸出檔名=film.mp4]
# 需求：ffmpeg、ffprobe
# 注意：每段影片都必須有聲音軌；沒有聲音的片段會自動補上靜音。
set -euo pipefail

DIR="${1:-.}"
OUT="${2:-film.mp4}"

command -v ffmpeg >/dev/null || { echo "找不到 ffmpeg，請先安裝。" >&2; exit 1; }

# 依檔名排序（scene01.mp4, scene02.mp4 ...）
mapfile -t FILES < <(find "$DIR" -maxdepth 1 -type f -name 'scene*.mp4' | sort)
N=${#FILES[@]}
[ "$N" -gt 0 ] || { echo "在 $DIR 找不到 scene*.mp4" >&2; exit 1; }
echo "找到 $N 段影片，開始合併 → $OUT"

INPUTS=()
FILTER=""
for i in "${!FILES[@]}"; do
  INPUTS+=(-i "${FILES[$i]}")
  # 統一尺寸、畫面比例、影格率、取樣率，避免接合時出錯
  FILTER+="[$i:v]scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:(ow-iw)/2:(oh-ih)/2,setsar=1,fps=24,format=yuv420p[v$i];"
  if ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 "${FILES[$i]}" | grep -q .; then
    FILTER+="[$i:a]aresample=44100,aformat=sample_fmts=fltp:channel_layouts=stereo[a$i];"
  else
    # 沒有聲音軌：補一段等長靜音
    DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "${FILES[$i]}")
    FILTER+="aevalsrc=0:d=${DUR}:s=44100:c=stereo[a$i];"
  fi
done
for i in "${!FILES[@]}"; do FILTER+="[v$i][a$i]"; done
FILTER+="concat=n=${N}:v=1:a=1[v][a]"

ffmpeg -y "${INPUTS[@]}" -filter_complex "$FILTER" \
  -map "[v]" -map "[a]" -c:v libx264 -crf 18 -pix_fmt yuv420p -c:a aac -b:a 192k \
  -movflags +faststart "$OUT"

echo "完成：$OUT"
