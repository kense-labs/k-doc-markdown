namespace doc_markdown;

import std;

struct Block { kind: i64 = 0, level: i64 = 0, start: i64 = 0, end: i64 = 0 }
struct Document { blocks: Block[256] = [Block { .. }; 256], n: i64 = 0 }
fn markdown_diagnostic(n: i64, limit: i64) -> const u8[:] { if n >= limit || n >= 256 { return "block limit"; } return ""; }
fn parse_blocks(s: const u8[:], limit: i64, out: Document&) -> bool {
    var d = Document { .. }; var at = 0; var code = false;
    for row in split(s, '\n') { let start = at; at += row.len + 1;
        if code { d.blocks[d.n - 1].end = at - 1; if trim(row) == "```" { code = false; } continue; }
        if trim(row).len == 0 { continue; }
        if markdown_diagnostic(d.n, limit).len > 0 { return false; }
        var level = 0; while level < row.len && row[level] == '#' { level += 1; }
        var kind = 0;
        if level > 0 && level <= 6 && level < row.len && row[level] == ' ' { kind = 1; }
        else if starts_with(row, "- ") || starts_with(row, "* ") { kind = 2; }
        else if starts_with(row, "```") { kind = 3; code = true; }
        d.blocks[d.n] = Block { kind, if kind == 1 { level } else { 0 }, start, at - 1 }; d.n += 1;
    }
    out = d; return true;
}
