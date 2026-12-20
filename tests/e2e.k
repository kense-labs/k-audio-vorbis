import std;
import audio_vorbis from "..";

fn main() {
    var v = audio_vorbis::VorbisIdent { header_ok: true, channels: 2, sample_rate: 44100, bs0: 256, bs1: 2048 };
    let r = audio_vorbis::decode_audio(v);
    assert(r.ok && r.channels == 2 && r.max_window == 2048);

    var bad = audio_vorbis::VorbisIdent { header_ok: true, channels: 2, sample_rate: 44100, bs0: 2048, bs1: 256 };
    let e = audio_vorbis::decode_audio(bad);
    assert(!e.ok && e.rc == 3);
    assert(audio_vorbis::vorbis_diagnostic(e.rc) == "invalid_vorbis_blocksize");
    assert(audio_vorbis::vorbis_diagnostic(0) == "ok");
    assert(audio_vorbis::vorbis_diagnostic(1) == "invalid_vorbis_ident_header");
    assert(audio_vorbis::vorbis_diagnostic(2) == "invalid_channels_or_rate");
    assert(audio_vorbis::vorbis_diagnostic(3) == "invalid_vorbis_blocksize");
    assert(audio_vorbis::vorbis_diagnostic(99) == "unknown_error");
    var cov_s_1 = audio_vorbis::VorbisIdent { header_ok: false, channels: 2, sample_rate: 44100, bs0: 256, bs1: 2048 };
    let cov_r_1 = audio_vorbis::decode_audio(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = audio_vorbis::VorbisIdent { header_ok: true, channels: 0, sample_rate: 44100, bs0: 256, bs1: 2048 };
    let cov_r_2 = audio_vorbis::decode_audio(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
