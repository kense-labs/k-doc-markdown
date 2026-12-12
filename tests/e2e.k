import std;
import doc_markdown from "..";

fn main() {
    let s = "## 中文\n- a\n```k\n# x\n```";
    var d = doc_markdown::Document { .. }; assert(doc_markdown::parse_blocks(s, 3, d) && d.n == 3 && d.blocks[0].level == 2);
    assert(d.blocks[1].kind == 2 && d.blocks[2].kind == 3 && d.blocks[2].end == s.len);
    assert(!doc_markdown::parse_blocks(s, 2, d) && d.n == 3);
    print("E2E OK");
}
