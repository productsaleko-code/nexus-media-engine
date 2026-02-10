# Multi-bitrate HLS encoding
ffmpeg -i input.mp4 \
  -map 0:v:0 -map 0:a:0 -map 0:v:0 -map 0:a:0 \
  -c:v libx264 -crf 22 -c:a aac -ar 48000 \
  -filter:v:0 scale=w=1920:h=1080 -maxrate:v:0 5000k \
  -filter:v:1 scale=w=1280:h=720 -maxrate:v:1 2500k \
  -f hls -hls_time 6 -hls_playlist_type vod \
  -hls_segment_filename "video_%v_%03d.ts" \
  -master_pl_name "master.m3u8" \
  -var_stream_map "v:0,a:0,name:1080p v:1,a:1,name:720p" \
  "video_%v.m3u8"