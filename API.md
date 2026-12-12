# 倒排索引接口草案

建议导入名为 `search_inverted`。以下为讨论用伪签名，未承诺 K ABI。

```text
postings(input, options) -> Result
inverted_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 文档集合与检索条件，首个夹具使用「为倒排索引构造最小有效文档集合与检索条件，调用 postings。对照组覆盖含中英文和同分结果的小语料」 |
| 成功 | 返回候选及评分，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。无命中返回空结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
