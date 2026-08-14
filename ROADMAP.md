# Qwen-Ascend-Finetuning-Lab Roadmap

## Phase 0: Foundation

目标：建立 PyTorch 和深度学习基础。

- Tensor
- Matrix Multiplication
- Autograd
- Neural Network
- Optimizer
- GPU/NPU 基础概念

输出：

- 能读懂简单 PyTorch 训练代码
- 理解 forward / loss / backward / update

---

## Phase 1: LLM Fundamentals

目标：理解大语言模型工作机制。

学习内容：

- Tokenizer
- Embedding
- Positional Encoding
- Attention
- Transformer Block
- Decoder-only LLM
- Next Token Prediction

输出：

- 能解释 Qwen 模型结构

---

## Phase 2: LLM Fine-tuning

目标：掌握实际微调流程。

学习内容：

- Pre-training
- Instruction Tuning
- SFT
- PEFT
- LoRA
- QLoRA
- Dataset Formatting
- Evaluation

实验：

- 小模型 LoRA 微调
- 自定义数据集 SFT

---

## Phase 3: Model Deployment

目标：理解大模型推理系统。

学习内容：

- Model Loading
- KV Cache
- Quantization
- Batch Inference
- vLLM
- Serving API

---

## Phase 4: Ascend Ecosystem

目标：理解华为昇腾大模型部署链路。

学习内容：

- Ascend NPU
- CANN
- torch_npu
- MindSpeed
- HCCL
- Parallel Training

---

## Phase 5: Qwen + Ascend Practice

最终目标：

完成：

1. Qwen 模型推理部署
2. Ascend 环境适配
3. LoRA/SFT 微调
4. 微调模型部署
5. 性能测试与总结
