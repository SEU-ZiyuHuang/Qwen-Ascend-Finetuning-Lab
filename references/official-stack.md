# Official stack references

核对日期：2026-08-17。此页记录版本敏感事实；真正部署或微调前必须再次核对，不把今天的兼容性当作永久结论。

## 已核对的目标

- 官方模型 ID：`Qwen/Qwen3.6-35B-A3B`。
- 官方资料将其描述为 MoE 模型：约 35B 总参数、3B 激活参数。
- 本仓库的最终目标因此写作 **Qwen3.6-35B-A3B**，而不是模糊的“Qwen 35B”。

## 官方入口

- [QwenLM/Qwen3.6](https://github.com/QwenLM/Qwen3.6)：型号、官方部署和微调入口。
- [Qwen/Qwen3.6-35B-A3B](https://huggingface.co/Qwen/Qwen3.6-35B-A3B)：模型卡与权重格式。
- [vLLM Ascend 文档](https://docs.vllm.ai/projects/ascend/en/latest/)：Ascend 推理服务文档。
- [vLLM Ascend 支持矩阵](https://docs.vllm.ai/projects/ascend/en/latest/user_guide/support_matrix/supported_models.html)：模型、硬件与功能支持状态。
- [Ascend/MindSpeed-LLM](https://github.com/Ascend/MindSpeed-LLM)：Ascend 训练与微调工程入口。
- [MindSpeed-LLM 支持模型](https://github.com/Ascend/MindSpeed-LLM/blob/master/docs/en/pytorch/models/supported_models.md)：训练侧已验证模型与规模。

## 实操前必须重新冻结的变量

1. 目标 Ascend 设备的准确型号、单卡内存、卡数和互联拓扑；
2. 驱动、固件、CANN、PyTorch、torch_npu 的兼容组合；
3. vLLM Ascend 或 MindSpeed-LLM 的 tag/commit 与容器镜像；
4. 目标模型格式、精度/量化方式、最大上下文和多模态需求；
5. 微调方法、数据规模、序列长度、batch、优化器状态与 checkpoint 空间；
6. 支持矩阵中的 ✅、实验性和未验证项目。

课程前半段只学习稳定原理。到真实 Ascend 环境后，再根据上述冻结结果生成可执行命令和容量预算。
