namespace core;

import std;

fn valid_bs(bs: i64) -> bool {
    return bs >= 64 && bs <= 8192 && (bs & (bs - 1)) == 0;
}
