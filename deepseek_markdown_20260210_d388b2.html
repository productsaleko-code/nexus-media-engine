# FFmpeg Pipeline for MAUU

## Overview

MAUU works with standard video encoding pipelines. Here's a complete example of encoding video for MAUU with HLS output and AI inference preparation.

## Complete Encoding Script

```bash
#!/bin/bash

# MAUU Video Encoding Pipeline
# Input: source.mov (ProRes 422 HQ)
# Output: HLS multi-bitrate with metadata for AI inference

INPUT="source.mov"
OUTPUT_DIR="output"
VIDEO_ID="demo-123"

# Create output directory
mkdir -p $OUTPUT_DIR

# 1. Generate scene detection data for AI
echo "Generating scene detection data..."
ffmpeg -i $INPUT \
  -vf "select='gt(scene,0.3)',metadata=print:file=$OUTPUT_DIR/scenes.txt" \
  -f null -

# 2. Extract audio features (for emotion analysis)
echo "Extracting audio features..."
ffmpeg -i $INPUT \
  -vn -acodec pcm_s16le -ar 44100 -ac 2 \
  -f wav $OUTPUT_DIR/audio.wav

# 3. Encode multi-bitrate HLS
echo "Encoding HLS streams..."
ffmpeg -i $INPUT \
  # Video streams
  -map 0:v:0 -c:v:0 libx264 -b:v:0 5000k -maxrate:v:0 5350k \
    -bufsize:v:0 7500k -g 60 -sc_threshold 0 -keyint_min 60 \
    -profile:v:0 high -level 4.0 -x264opts:0 "no-scenecut" \
    -filter:v:0 "scale=1920:1080" \
  
  -map 0:v:0 -c:v:1 libx264 -b:v:1 2800k -maxrate:v:1 2996k \
    -bufsize:v:1 4200k -g 60 -sc_threshold 0 -keyint_min 60 \
    -profile:v:1 high -level 4.0 -x264opts:1 "no-scenecut" \
    -filter:v:1 "scale=1280:720" \
  
  -map 0:v:0 -c:v:2 libx264 -b:v:2 1400k -maxrate:v:2 1498k \
    -bufsize:v:2 2100k -g 60 -sc_threshold 0 -keyint_min 60 \
    -profile:v:2 high -level 4.0 -x264opts:2 "no-scenecut" \
    -filter:v:2 "scale=854:480" \
  
  # Audio streams
  -map 0:a:0 -c:a:0 aac -b:a:0 128k \
  -map 0:a:0 -c:a:1 aac -b:a:1 96k \
  -map 0:a:0 -c:a:2 aac -b:a:2 64k \
  
  # Subtitle streams
  -i subtitles_en.vtt -i subtitles_fr.vtt \
  -map 3 -c:s:0 webvtt \
  -map 4 -c:s:1 webvtt \
  
  # HLS packaging
  -f hls \
  -hls_time 6 \
  -hls_playlist_type vod \
  -hls_flags independent_segments \
  -hls_segment_type mpegts \
  -hls_segment_filename "$OUTPUT_DIR/segment_%v_%03d.ts" \
  -master_pl_name "master.m3u8" \
  -var_stream_map \
    "v:0,a:0,s:0,name:1080p v:1,a:1,s:0,name:720p v:2,a:2,s:0,name:480p" \
  "$OUTPUT_DIR/video_%v.m3u8"

# 4. Generate thumbnails for AI analysis
echo "Generating thumbnails..."
ffmpeg -i $INPUT \
  -vf "fps=1/10,scale=320:-1" \
  "$OUTPUT_DIR/thumbnails/thumb_%04d.jpg"

# 5. Create MAUU metadata file
echo "Creating MAUU metadata..."
cat > $OUTPUT_DIR/metadata.json << EOF
{
  "id": "$VIDEO_ID",
  "title": "Demo Video",
  "duration": $(ffprobe -v error -show_entries format=duration \
    -of default=noprint_wrappers=1:nokey=1 $INPUT),
  "availableQualities": ["1080p", "720p", "480p"],
  "audioLanguages": ["en", "fr"],
  "subtitleLanguages": ["en", "fr"],
  "tags": ["demo", "tutorial"],
  "cdnHints": {
    "primary": "cloudfront",
    "fallback": "fastly"
  },
  "aiReady": true,
  "encodingProfile": "mauu-adaptive"
}
EOF

echo "Encoding complete! Files available in: $OUTPUT_DIR"