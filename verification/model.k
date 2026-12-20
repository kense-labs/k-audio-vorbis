import std;
import audio_vorbis from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let b0s: i64[3] = [100, 256, 4096];
    let chs: i64[2] = [0, 2];
    for bi in 0..3 {
        for ci in 0..2 {
            let b0 = b0s[bi];
            let ch = chs[ci];
            var v = audio_vorbis::VorbisIdent { header_ok: true, channels: ch, sample_rate: 44100, bs0: b0, bs1: 2048 };
            let res = audio_vorbis::decode_audio(v);
            let exp = (ch > 0) && (b0 == 256);
            let post = if exp {
                res.rc == 0 && res.max_window == 2048
            } else {
                res.rc > 0 && res.max_window == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
