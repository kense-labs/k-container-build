# 有限域契约验证

- 实现提交 `7ee3de8af09d140da522df92d3d765abc57196b3`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为容器构建上下文打包器，校验相对路径无穿越（拒绝 .. 与绝对路径）、应用忽略规则并强制上下文总字节配额。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 5 个，为假的有 27 个。
- 输入边界为路径安全性、忽略标志、文件大小与上下文字节上限共 36 组打包验证。
- 契约文件 SHA-256 为 `633ca7951d81fbef7459ea53254dbf550b0841f615201d80dd7e2d859df150c8`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if ctx.total_bytes + size > ctx.max_bytes {` 改为 `    if ctx.total_bytes > ctx.max_bytes {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
