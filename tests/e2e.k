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
    print("E2E OK");
}
