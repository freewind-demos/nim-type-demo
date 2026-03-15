# Nim 类型系统演示

# 基本类型
var intVar: int = 42
var floatVar: float = 3.14
var stringVar: string = "Hello"
var boolVar: bool = true

# 数组 - 固定大小，同类型
var arr: array[5, int] = [1, 2, 3, 4, 5]

# 序列 - 动态大小
var seqVar: seq[int] = @[1, 2, 3, 4, 5]
seqVar.add(6)

# 元组 - 不同类型
var tupleVar: tuple[name: string, age: int] = ("Alice", 25)
echo "Name: ", tupleVar.name, ", Age: ", tupleVar.age

# 集合
var setVar: set[char] = {'a', 'b', 'c'}

# 枚举
type
  Color = enum
    colRed,
    colGreen,
    colBlue

var color: Color = colRed

# 自定义对象
type
  Person = object
    name: string
    age: int

var person = Person(name: "Bob", age: 30)

# 类型别名
type
  IntList = seq[int]

var numbers: IntList = @[1, 2, 3]

# 主程序
when isMainModule:
  echo "=== 基本类型 ==="
  echo "int: ", intVar
  echo "float: ", floatVar
  echo "string: ", stringVar
  echo "bool: ", boolVar

  echo "\n=== 数组 ==="
  for i in arr:
    echo "arr: ", i

  echo "\n=== 序列 ==="
  echo "seq: ", seqVar

  echo "\n=== 元组 ==="
  echo tupleVar

  echo "\n=== 枚举 ==="
  echo "Color: ", color, " = ", ord(color)

  echo "\n=== 对象 ==="
  echo "Person: ", person.name, " is ", person.age, " years old"

  echo "\n=== 类型推断 ==="
  let autoInferred = 100  # 推断为 int
  echo "Inferred type: ", type(autoInferred)
