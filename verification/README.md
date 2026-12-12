# 有限域契约验证

- 实现提交 `15ebc1c4286ce821cd7e68d14b7916645b225005`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为提取 Markdown ATX 标题、无序列表项、普通行和围栏代码块，保留原文区间。最多 256 块，不解析内联语法。
- [独立判据及枚举](model.k) 生成 128 个观察值，期望为真的有 36 个，为假的有 92 个。
- 输入边界为0 至 15 个标题和 0 至 7 的块预算。
- 契约文件 SHA-256 为 `947856f4c29f478c157f9503941dd78e2c68e39587eac7e7734808edb15f3c86`。

## 结果

```text
states: 255 generated, 128 distinct, 0 left on queue, depth 2
actions (times enabled): Done=127 Evaluate=127
VERDICT: PASS
states: 257 generated, 129 distinct, 0 left on queue, depth 2
actions (times enabled): Done=128 Evaluate=128
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `fn markdown_diagnostic(n: i64, limit: i64) -> const u8[:] { if n >= limit || n >= 256 { return "block limit"; } return ""; }` 改为 `fn markdown_diagnostic(n: i64, limit: i64) -> const u8[:] { if n > limit || n >= 256 { return "block limit"; } return ""; }` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
