# k-num-decimal

K0161 · 定点十进制 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有符号定点十进制，0 至 18 位小数，支持精确模式或中点取偶，溢出拒绝。

## 架构与安装

公开接口与实现位于 [`num_decimal.k`](num_decimal.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_decimal;`：

```sh
k add kense-labs/k-num-decimal --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_decimal.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：0.00 至 0.99 按一位小数进行精确转换及中点舍入。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
