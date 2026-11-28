# slotline_audio

Audio IO abstractions, Opus voice codec, adaptive jitter buffer, and audio batching for Slotline.

## Responsibilities

- **AudioIo**: Abstract interface for 16 kHz mono 20 ms PCM audio capture and playback, with in-memory `SimulatedAudioIo` implementation.
- **OpusCodec**: Abstract interface and deterministic `SlotlineOpusCodec` implementation (16 kHz wideband, 16 kbps CBR, exact 40-byte packets, Packet Loss Concealment).
- **JitterBuffer**: Adaptive jitter buffer with 150 ms initial target (80..400 ms dynamic adaptation range), underrun handling, duplicate suppression, late-frame dropping, and redundant packet recovery.
- **AudioBatcher**: Groups 20 ms frames into 200 ms batches (10 frames), handles optional redundant frame prefixing, and prevents unbounded send queues under network backpressure.
