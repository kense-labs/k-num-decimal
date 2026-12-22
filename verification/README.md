# 有限域契约验证

- 实现提交 `2830404ac18383d667f90e3edb12fc6d378fc68c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有符号定点十进制，0 至 18 位小数，支持精确模式或中点取偶，溢出拒绝。
- [独立判据及枚举](model.k) 生成 250 个观察值，期望为真的有 160 个，为假的有 90 个。
- 输入边界为0.00 至 0.99 按一位小数进行精确转换及中点舍入。
- 契约文件 SHA-256 为 `b69a38aeadfde804968763e0ad1f2025b0ec43f22415b2cb6aacabeec68e3944`。

## 结果

```text
states: 499 generated, 250 distinct, 0 left on queue, depth 2
actions (times enabled): Done=249 Evaluate=249
VERDICT: PASS
states: 501 generated, 251 distinct, 0 left on queue, depth 2
actions (times enabled): Done=250 Evaluate=250
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if first > 5 || (first == 5 && (tail || (mag & 1) == 1)) {` 改为 `if first > 6 || (first == 5 && (tail || (mag & 1) == 1)) {` 后，第 106 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
