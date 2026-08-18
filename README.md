# Qwen-Ascend-Finetuning-Lab

这是一个以 **Qwen3.6-35B-A3B + 昇腾 Ascend** 为最终工程目标、以“你亲手解释、编写、运行和排错”为学习证据的长期实验仓库。

仓库不会提前堆满答案。每次只推进一个小能力，按下面的闭环学习：

```text
短讲一个概念
      ↓
先预测或解释
      ↓
独立写一个小练习
      ↓
运行并保留输出/错误
      ↓
逐点复盘与边界测试
      ↓
通过验收后沉淀到 notes/experiments/
```

## 从这里开始

1. 查看 [`PROGRESS.md`](PROGRESS.md)，只做“当前任务”。
2. 打开当前练习 [`exercises/phase-00/01-first-tensor/README.md`](exercises/phase-00/01-first-tensor/README.md)。
3. 在 `submission.py` 中写第一次尝试，即使报错也保留。
4. 把代码和完整运行输出交给导师检查；没有验收前不进入下一课。

当前证据状态：Tensor 已被讲解，但还没有收到学习者独立代码与运行结果，因此仍是 **🟡 巩固中**，不能标记为掌握。

## 教学系统

- [`LEARNING_CONTRACT.md`](LEARNING_CONTRACT.md)：师生约定、提示等级和验收规则。
- [`ROADMAP.md`](ROADMAP.md)：从小白到目标项目的能力门槛。
- [`curriculum/`](curriculum/)：各阶段课程与每课验收条件。
- [`exercises/`](exercises/)：进行中的题目、尝试、错误与复盘。
- [`daily/`](daily/)：每次完成后的学习证据。
- [`PROGRESS.md`](PROGRESS.md)：唯一的长期掌握状态看板。
- [`scripts/sync_completed_lesson.ps1`](scripts/sync_completed_lesson.ps1)：课程完成后，安全提交并推送本节学习改动。
- [`references/`](references/)：版本敏感的官方资料与核对日期。
- `experiments/`：验收通过的学习者代码，不存导师代写答案。
- `notes/`：验收通过的学习者总结，不存预制长篇讲义。

## 能力主线

```text
Python / PyTorch 基础
→ 训练循环与调试
→ Tokenizer / Embedding / Attention / Transformer
→ 小模型推理、SFT、LoRA 与评估
→ Linux / CANN / torch_npu / HCCL / vLLM Ascend / MindSpeed-LLM
→ Qwen3.6-35B-A3B 资源规划
→ Ascend 推理、微调、评估、服务化与性能报告
```

路线按“掌握门槛”推进，不按日历强行赶课。每 5 次学习进行一次检查点；基础薄弱就插入前置课，提前完成就做迁移题或边界测试。

## 安全边界

- 不提交公司内部数据、密钥、服务器地址、访问令牌或未公开文档。
- `data/` 只放公开、合成或确认可公开的脱敏样例。
- 大模型权重、训练产物和真实环境配置不进入 Git。
- 昇腾软件栈与模型兼容性会变化，执行项目前必须重新核对 [`references/official-stack.md`](references/official-stack.md)。
