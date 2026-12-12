import std;
import doc_markdown from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 128 { var s = str(""); var d = doc_markdown::Document { .. }; let n = i % 16;
        for j in n { s.append("# x\n"); } let ok = doc_markdown::parse_blocks(s, i / 16, d);
        law(i, n <= i / 16, ok, if ok { d.n == n && (n == 0 || d.blocks[n - 1].start == 4 * (n - 1)) } else { d.n == 0 }); }
}
