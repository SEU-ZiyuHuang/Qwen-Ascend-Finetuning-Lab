# Curriculum map

课程以能力依赖关系组织，而不是按日期强制推进。详细路线见根目录 [`ROADMAP.md`](../ROADMAP.md)。

| 阶段 | 现在是否解锁 | 学习结果 |
|---|---|---|
| Phase 00：PyTorch 与训练基础 | 是 | 独立写出、运行、解释并调试最小训练程序 |
| Phase 01：LLM 原理 | 否 | 从文本、token 到 logits 解释 decoder-only 模型 |
| Phase 02：小模型微调 | 否 | 用可复现实验完成数据准备、SFT/LoRA 与评估 |
| Phase 03：推理与服务 | 否 | 部署 API，并用 TTFT、TPOT、吞吐和并发解释性能 |
| Phase 04：Ascend 工程 | 否 | 核对环境、运行 NPU 工作负载并分层排错 |
| Phase 05：Qwen3.6-35B-A3B 项目 | 否 | 完成资源规划、微调、评估、部署和工程报告 |

## 解锁原则

- 当前阶段的出口验收未通过，不建立下一阶段的活动练习。
- 后续阶段可以保留能力地图，但具体命令、版本和硬件参数应在接近实操时重新查官方资料。
- 发现 Python、Linux、数学或 Git 前置能力缺失时，插入一节最小补课，不改变长期目标。

当前详细课程：[`phase-00-foundations.md`](phase-00-foundations.md)。
