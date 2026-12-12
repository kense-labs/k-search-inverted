import std;
import search_inverted from "..";

fn main() {
    var t = search_inverted::Index { .. }; search_inverted::add(t, "中文", 3); search_inverted::add(t, "中文", 1); search_inverted::add(t, "test", 1);
    var h: search_inverted::Hit[3] = [search_inverted::Hit { .. }; 3]; assert(search_inverted::postings(t, "中文", h) == 2 && h[0].id == 1);
    assert(search_inverted::postings(t, "中文", h[..1]) == -1 && h[0].id == 1);
    print("E2E OK");
}
