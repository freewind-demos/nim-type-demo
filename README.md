# Nim 类型系统演示

## 简介

展示 Nim 强大的类型系统，包括基本类型、数组、序列、元组、枚举、对象等。

## 基本原理

Nim 是静态类型语言，但支持强大的类型推断。主要类型：
- 基本类型：int, float, string, bool
- 复合类型：array, seq, tuple, set
- 用户定义类型：enum, object

## 启动和使用

### 环境要求
- Nim >= 2.0

### 运行命令
```bash
nim c -r types.nim
```

## 教程

### 数组 vs 序列

```nim
# 数组 - 固定大小，栈分配
var arr: array[5, int] = [1, 2, 3, 4, 5]

# 序列 - 动态大小，堆分配
var seqVar: seq[int] = @[1, 2, 3]
seqVar.add(4)  # 可以动态添加
```

### 元组

元组可以包含不同类型：
```nim
var t: tuple[name: string, age: int] = ("Alice", 25)
```

### 枚举

```nim
type
  Color = enum
    colRed,
    colGreen,
    colBlue
```

### 对象变体

类似其他语言的 discriminated union：
```nim
type
  Shape = object
    case kind: string
    of "circle":
      radius: float
    of "rectangle":
      width, height: float
```

## 总结

Nim 的类型系统特点：
- 静态类型 + 类型推断
- 代数数据类型（对象变体）
- 强大的泛型支持
- 编译时类型检查
