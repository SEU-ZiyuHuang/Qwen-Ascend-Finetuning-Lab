# Mastery-gated roadmap

这不是固定周数的课程表。每个阶段只有在出口验收通过后才进入下一阶段；预计课次数只是容量参考，不是赶课要求。

| 阶段 | 核心能力 | 代表性作品 | 出口验收 |
|---|---|---|---|
| Phase 00 基础（约 15–20 课） | Python 补缺、Tensor、shape/dtype/device、矩阵运算、autograd、训练循环、排错 | 独立完成并解释一个线性回归训练实验 | 能从错误信息定位 shape/device/dtype 问题；能解释 forward → loss → backward → update |
| Phase 01 LLM 原理（约 15–20 课） | tokenizer、embedding、softmax、attention、Transformer、next-token prediction | 用小张量手算并实现最小 attention；画出 decoder 数据流 | 能从输入文本解释到 logits；能说明维度变化、计算量与 KV cache 来源 |
| Phase 02 小模型微调（约 12–18 课） | 数据格式、SFT、LoRA、训练/验证划分、指标、过拟合、实验可复现 | 在可承受的小模型上完成 LoRA，保留配置、日志和对比评估 | 能解释每个关键配置；基线与微调后结果可复现；能识别数据泄漏 |
| Phase 03 推理与服务（约 10–15 课） | 权重加载、精度与量化、batch、KV cache、吞吐/时延、OpenAI 兼容 API | 小模型 API 服务与基准报告 | 能区分 TTFT、TPOT、吞吐、并发；能用证据说明瓶颈 |
| Phase 04 Ascend 工程（约 12–18 课） | Linux/容器、驱动/CANN/torch_npu 版本链、HCCL、监控、vLLM Ascend、MindSpeed-LLM | 环境核对表、最小 NPU 算子、单/多卡冒烟测试 | 能从版本、设备、算子、通信四层排查失败；形成可复现环境清单 |
| Phase 05 目标项目（按环境自适应） | Qwen3.6-35B-A3B 资源估算、Ascend 推理、LoRA/SFT、评估、服务化、性能调优 | 端到端项目报告与可复现脚本 | 从空环境到服务/API；完成训练前后评估、容量与性能报告、故障复盘 |

## 贯穿全程的工程能力

- Git：每个验收成果对应有意义的提交，不提交权重、密钥和敏感数据。
- Linux：能阅读进程、内存、磁盘、网络与设备状态。
- 可复现性：记录模型 ID、commit/tag、镜像、包版本、随机种子、数据版本和命令。
- 资源意识：每次实验都回答“用了多少内存、计算、磁盘和时间”。
- 排错：保留原始错误，先解释错误再修复，不把“换个版本试试”当作根因分析。

## 自适应规则

- 任一新语法或 API 阻塞当前任务时，暂停主线并插入最小前置课。
- 某项连续需要逐行提示时保持 🟡，下一课继续同一核心概念。
- 提前通过时先做迁移题、边界情况或性能比较，不立刻堆入新知识。
- 每 5 次完成课检查一次解释、独立实现、测试、边界与工程连接。
- 只有 `PROGRESS.md` 中的验收证据可以解锁下一阶段。

Phase 00 的逐课设计见 [`curriculum/phase-00-foundations.md`](curriculum/phase-00-foundations.md)。后续阶段会在接近时结合当时的官方模型、Ascend 硬件和软件兼容矩阵展开，避免提前固化过时命令。
