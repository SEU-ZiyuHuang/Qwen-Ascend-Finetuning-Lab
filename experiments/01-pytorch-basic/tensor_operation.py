import torch


def main():
    # 创建一个 Tensor
    x = torch.tensor([
        [1.0, 2.0],
        [3.0, 4.0]
    ])

    print("Tensor:")
    print(x)

    print("\nShape:")
    print(x.shape)

    # Tensor 加法
    y = x + x
    print("\nAddition:")
    print(y)

    # 矩阵乘法
    w = torch.tensor([
        [1.0, 0.0],
        [0.0, 1.0]
    ])

    z = x @ w
    print("\nMatrix multiplication:")
    print(z)


if __name__ == "__main__":
    main()
