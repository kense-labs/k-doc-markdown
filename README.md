# k-doc-markdown

K 语言的轻量标记解析库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

提取 Markdown ATX 标题、无序列表项、普通行和围栏代码块，保留原文区间。最多 256 块，不解析内联语法。

## 使用

```k
import doc_markdown from "kense-labs/k-doc-markdown@main";
```

[实际接口](doc_markdown.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 至 15 个标题和 0 至 7 的块预算。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
