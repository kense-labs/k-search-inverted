namespace search_inverted;

import std;

struct Hit { id: i64 = 0, count: i64 = 0 }
struct Index { keys: u8[..63][256] = [default<u8[..63]>(); 256], hits: Hit[256] = [Hit { .. }; 256], n: i64 = 0 }
fn add(t: Index&, word: const u8[:], id: i64) -> bool {
    if word.len == 0 || word.len > 63 || id < 0 { return false; }
    for j in t.n { if t.keys[j][..] == word && t.hits[j].id == id {
        if t.hits[j].count == 9223372036854775807 { return false; } t.hits[j].count += 1; return true; } }
    if t.n == 256 { return false; } t.keys[t.n] = word; t.hits[t.n] = Hit { id, 1 }; t.n += 1; return true;
}
fn before(a: Hit, b: Hit) -> bool { return a.count > b.count || (a.count == b.count && a.id < b.id); }
fn postings(t: Index&, word: const u8[:], out: Hit[:]) -> i64 {
    var n = 0; for j in t.n { if t.keys[j][..] == word { n += 1; } } if n > out.len { return -1; }
    var used = 0; for j in t.n { if t.keys[j][..] != word { continue; }
        var i = used; while i > 0 && before(t.hits[j], out[i - 1]) { out[i] = out[i - 1]; i -= 1; }
        out[i] = t.hits[j]; used += 1; }
    return used;
}
