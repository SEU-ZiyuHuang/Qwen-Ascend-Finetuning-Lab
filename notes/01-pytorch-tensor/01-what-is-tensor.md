# Day 1 - Tensor 是什么？

## 学习目标

今天只解决一个问题：

> 为什么深度学习、大模型、Qwen 最终都可以看成 Tensor 运算？

完成后应该理解：

- Tensor 与普通数组的区别
- Tensor 的维度（shape）
- batch、sequence length、hidden size 的含义
- 为什么 Transformer 中大量使用矩阵运算

---

## 1. Tensor 是什么？

Tensor 可以理解为：

> 支持 GPU/NPU 加速计算的多维数组。

Python 中：

```python
list = [1,2,3]
```

只是普通数据结构。

PyTorch 中：

```python
import torch

x = torch.tensor([1,2,3])
```

它是 Tensor，可以被放到 GPU/NPU 上执行高速计算。

---

## 2. Tensor 的维度

### 标量 Scalar

一个数字：

```
3
```

shape:

```
[]
```

---

### 向量 Vector

例如：

```
[1,2,3]
```

shape:

```
[3]
```

---

### 矩阵 Matrix

例如：

```
[
 [1,2],
 [3,4]
]
```

shape:

```
[2,2]
```

---

## 3. 大模型中的 Tensor

假设输入一句话：

```
我喜欢人工智能
```

经过 tokenizer 后：

```
[token1, token2, token3, token4]
```

经过 embedding：

```
[4, 4096]
```

表示：

- 4 个 token
- 每个 token 是 4096 维向量

实际大模型通常加入 batch：

```
[batch_size, sequence_length, hidden_size]
```

例如：

```
[8, 2048, 4096]
```

表示：

- 8 条输入
- 每条最多 2048 token
- 每个 token 使用 4096 维隐藏表示

---

## 4. 为什么大模型依赖矩阵乘法？

Transformer 中大量计算：

```
输入 Tensor
    ↓
矩阵乘法
    ↓
新的 Tensor
```

例如：

```
Y = XW
```

这也是 GPU/NPU 擅长的任务。

---

## 今日检查问题

1. Tensor 和 Python list 最大区别是什么？

2. `[8,2048,4096]` 三个数字分别代表什么？

3. 为什么 AI 芯片特别擅长矩阵乘法？

4. 为什么大模型推理需要大量显存？
