# Qwen-Ascend-Finetuning-Lab

面向 **Qwen 大模型 + 华为昇腾 Ascend NPU** 的专题学习与工程实践仓库。

本仓库以“先理解，再实现，最后部署”为主线，从 PyTorch/Tensor 基础开始，逐步学习 Transformer、LLM 推理、SFT/LoRA 微调、Ascend 软件栈以及多卡并行，最终目标是能够独立理解并完成 Qwen 系列模型在昇腾环境中的推理、微调与服务化部署。

## 学习主线

```text
PyTorch / Tensor
        ↓
Neural Network Basics
        ↓
Tokenizer / Embedding / Attention
        ↓
Transformer / LLM
        ↓
Inference / SFT / LoRA
        ↓
GPU / NPU / Memory
        ↓
CANN / torch_npu / MindSpeed
        ↓
Distributed Training / Inference
        ↓
Qwen + Ascend End-to-End Practice
```

## Repository Structure

```text
Qwen-Ascend-Finetuning-Lab/
├── README.md
├── ROADMAP.md
├── .gitignore
├── notes/                  # 按主题整理的学习笔记
├── experiments/            # 可运行的小实验
├── ascend/                 # 昇腾专项知识与实践
├── docs/                   # 调研、架构图和阶段总结
├── scripts/                # 后续部署/训练辅助脚本
└── data/                   # 仅放公开/脱敏示例数据说明
```

## Learning Method

每个主题尽量遵循统一闭环：

1. **Concept**：能用自己的话解释核心概念。
2. **Minimal Code**：完成一个最小可运行实验。
3. **Check Questions**：回答 3–5 个检查题。
4. **Engineering Link**：说明它与 Qwen / Ascend 的关系。
5. **Daily/Weekly Note**：记录今天学了什么、还有什么没懂。

## Current Stage

当前阶段：**Foundation — PyTorch / Tensor / Neural Network Basics**。

近期不追求直接把 35B 模型跑起来，而是先建立完整知识框架，为后续拿到 Ascend 910B 环境后的部署与微调做好准备。

## Safety Note

- 不上传公司内部数据、账号、密钥、服务器地址或未公开文档。
- `data/` 仅用于公开数据、合成数据或经过确认可公开的脱敏样例。
- 真实环境配置通过本地环境变量或私有配置管理，不提交到 Git。

## Target

最终能够清晰解释并实践：

```text
Qwen
→ PyTorch
→ SFT / LoRA
→ Memory & Parallelism
→ torch_npu
→ CANN
→ Ascend 910B
→ Inference / Fine-tuning / Serving
```
