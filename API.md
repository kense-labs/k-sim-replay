# 仿真状态重放接口草案

建议导入名为 `sim_replay`。以下为讨论用伪签名，未承诺 K ABI。

```text
replay_steps(input, options) -> Result
replay_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 初始物理状态和时间步，首个夹具使用「为仿真状态重放构造最小有效初始物理状态和时间步，调用 replay_steps。对照组覆盖静止物体和固定步长运动」 |
| 成功 | 返回下一状态与接触数据，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。零时间步不得引入额外能量 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
