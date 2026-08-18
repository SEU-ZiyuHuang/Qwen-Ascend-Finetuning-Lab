"""练习 02：二维 Tensor 与索引。

请先完成 notes.md 中的预测，再从空白开始写代码。
"""

# 在这里写你的第一次尝试。
import torch
a = torch.tensor([[10,20,30,40],
                 [50,60,70,80],
                 [90,100,110,120]])
print(a)
print(a.shape)
print(a[0,0],a[1,2],a[2,1])

