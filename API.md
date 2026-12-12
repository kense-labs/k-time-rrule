# 日历重复规则接口草案

建议导入名为 `time_rrule`。以下为讨论用伪签名，未承诺 K ABI。

```text
occurrences(input, options) -> Result
rrule_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 时刻与历法选项，首个夹具使用「为日历重复规则构造最小有效时刻与历法选项，调用 occurrences。对照组覆盖闰日、负时间戳、跨日时刻」 |
| 成功 | 返回带单位时间值，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。拒绝超范围日期和单位溢出 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
