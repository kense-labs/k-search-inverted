# 有限域契约验证

- 实现提交 `2ea7b28c63833702b61d2ee2a3bb7889f7cc3c0f`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为以 UTF-8 词项构建倒排表，按词频降序、文档 ID 升序输出，最多 256 个词项与文档组合。调用方先分词。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 63 个，为假的有 1 个。
- 输入边界为三篇文档各 0 到 3 次命中，核对排序、并列和空结果。
- 契约文件 SHA-256 为 `aeb638bdef9986f9b89913c1840c901ab0c906828429b2a74bb4f677d1156e24`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `fn before(a: Hit, b: Hit) -> bool { return a.count > b.count || (a.count == b.count && a.id < b.id); }` 改为 `fn before(a: Hit, b: Hit) -> bool { return a.count < b.count || (a.count == b.count && a.id < b.id); }` 后，第 6 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
