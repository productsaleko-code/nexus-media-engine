# Verify encoding quality
ffmpeg -i output/master.m3u8 \
  -vf "ssim=stats.txt" \
  -f null -

# Check segment timing
ffprobe -show_frames output/segment_0_001.ts | grep "pkt_dts_time"