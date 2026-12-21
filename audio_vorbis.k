namespace audio_vorbis;

import std;
import .internal.audio_vorbis_core;

struct VorbisIdent {
    header_ok:   bool = true,
    channels:    i64  = 2,
    sample_rate: i64  = 44100,
    bs0:         i64  = 256,
    bs1:         i64  = 2048,
}

struct VorbisInfo {
    ok:         bool = false,
    rc:         i64  = 0,
    channels:   i64  = 0,
    max_window: i64  = 0,
}

inline fn vorbis_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_vorbis_ident_header"; }
    if rc == 2 { return "invalid_channels_or_rate"; }
    if rc == 3 { return "invalid_vorbis_blocksize"; }
    return "unknown_error";
}

inline fn decode_audio(req: VorbisIdent&) -> VorbisInfo {
    if !req.header_ok {
        return VorbisInfo { ok: false, rc: 1, .. };
    }
    if req.channels <= 0 || req.channels > 8 || req.sample_rate <= 0 {
        return VorbisInfo { ok: false, rc: 2, .. };
    }
    if !audio_vorbis_core::valid_bs(req.bs0) || !audio_vorbis_core::valid_bs(req.bs1) || req.bs0 > req.bs1 {
        return VorbisInfo { ok: false, rc: 3, .. };
    }
    return VorbisInfo { ok: true, rc: 0, channels: req.channels, max_window: req.bs1 };
}
