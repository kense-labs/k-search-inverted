import std;
import search_inverted from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var t = search_inverted::Index { .. }; var h: search_inverted::Hit[3] = [search_inverted::Hit { .. }; 3]; let counts = [i / 16, i / 4 % 4, i % 4];
        for j in 3 { for k in counts[j] { search_inverted::add(t, "x", j); } }
        let n = search_inverted::postings(t, "x", h); var pos = 0; var valid = true;
        for rank in 3 { for j in 3 { if counts[j] == 3 - rank { valid = valid && h[pos].id == j && h[pos].count == counts[j]; pos += 1; } } }
        law(i, i != 0, n > 0, valid && n == pos); }
}
