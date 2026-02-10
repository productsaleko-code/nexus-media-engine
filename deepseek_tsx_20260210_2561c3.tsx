import { useMauuEngine } from 'mauu-engine/react';

function App() {
  const videoRef = useRef<HTMLVideoElement>(null);
  const { engine, state } = useMauuEngine({
    videoRef,
    videoId: 'demo-123',
    userId: 'user-456',
    metaEndpoint: '/api/mauu/meta/:id',
    inferenceEndpoint: '/api/mauu/infer/:id',
  });

  return (
    <div className="mauu-container">
      <video ref={videoRef} controls src="/video/master.m3u8" />
      <ControlPanel engine={engine} />
      <InferenceVisualizer data={state.inference} />
    </div>
  );
}