# k-search-inverted

K 语言的倒排索引库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

以 UTF-8 词项构建倒排表，按词频降序、文档 ID 升序输出，最多 256 个词项与文档组合。调用方先分词。

## 使用

```k
import search_inverted from "kense-labs/k-search-inverted@main";
```

[实际接口](search_inverted.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为三篇文档各 0 到 3 次命中，核对排序、并列和空结果。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
