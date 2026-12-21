# 定点十进制接口草案

建议导入名为 `num_decimal`。以下为讨论用伪签名，未承诺 K ABI。

```text
parse_decimal(s, scale, round_even, out) -> bool
decimal_diagnostic(scale) -> const u8[:]
decimal_from_int(value, scale, out) -> bool
decimal_rescale(d, new_scale, round_even, out) -> bool
decimal_add(a, b, out) -> bool
decimal_sub(a, b, out) -> bool
decimal_cmp(a, b) -> i64
decimal_neg(d, out) -> bool
decimal_abs(d, out) -> bool
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带精度的数值，首个夹具使用「为定点十进制构造最小有效带精度的数值，调用 parse_decimal。对照组覆盖零、最小正数和边界值」 |
| 成功 | 返回数值与精度信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。溢出或精度不足时显式报告 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
