# k-num-decimal

K 语言的定点十进制库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有符号定点十进制，0 至 18 位小数，支持精确模式或中点取偶，溢出拒绝。

## 使用

```k
import num_decimal from "kense-labs/k-num-decimal@main";
```

[实际接口](num_decimal.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0.00 至 0.99 按一位小数进行精确转换及中点舍入。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
