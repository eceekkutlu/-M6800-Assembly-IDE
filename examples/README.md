# M6800 Assembly IDE - Example Programs

This directory contains example assembly programs demonstrating various features and programming techniques for the Motorola 6800 microprocessor.

## 📚 Examples Overview

### 1. Hello World (`hello_world.asm`)
**Difficulty**: Beginner  
**Concepts**: Basic instructions, string storage, indexed addressing

Demonstrates how to store a string in memory character by character.

**What you'll learn:**
- Using `LDX` to work with pointers
- `STAA` for storing data
- `INX` for pointer arithmetic

---

### 2. Fibonacci Sequence (`fibonacci.asm`)
**Difficulty**: Intermediate  
**Concepts**: Loops, stack operations, arithmetic

Generates the first 10 Fibonacci numbers and stores them in memory.

**What you'll learn:**
- Loop control with counters
- Stack operations (`PSHA`, `PULA`)
- Accumulator arithmetic

---

### 3. Memory Copy (`memory_copy.asm`)
**Difficulty**: Beginner  
**Concepts**: Memory operations, indexed addressing, loops

Copies a block of memory from one location to another.

**What you'll learn:**
- Efficient memory manipulation
- Index register usage
- Data transfer techniques

---

### 4. Subroutine Demo (`subroutine_demo.asm`)
**Difficulty**: Advanced  
**Concepts**: Subroutines, recursion, stack management

Calculates factorial using recursive subroutine calls.

**What you'll learn:**
- `JSR` and `RTS` for subroutines
- Recursive programming
- Stack-based parameter passing

---

### 5. Bubble Sort (`bubble_sort.asm`)
**Difficulty**: Intermediate  
**Concepts**: Algorithms, nested loops, comparisons

Implements bubble sort algorithm to sort an array of bytes.

**What you'll learn:**
- Nested loop structures
- Comparison operations
- Data structure manipulation

---

## 🚀 How to Use

1. **Open in IDE**: Launch M6800 Assembly IDE and open any example file
2. **Assemble**: Press `F5` or click "⚙ Assemble"
3. **Load**: Press `F6` or click "📥 Load"
4. **Run**: Press `F9` or click "▶ Run" to execute
5. **Step**: Use `F10` or "⏯ Step" for instruction-by-instruction execution

## 🔍 Testing Examples

### Verification Steps
1. After running, check memory viewer for results
2. Compare with expected output (documented in each file)
3. Use step execution to understand program flow
4. Monitor register changes in real-time

### Expected Results

| Program | Check Location | Expected Value |
|---------|---------------|----------------|
| Hello World | $0200 | "HELLO" (48 45 4C 4C 4F) |
| Fibonacci | $0300 | 00 01 01 02 03 05 08 0D 15 22 |
| Memory Copy | $2000 | Copy of data from $1000 |
| Factorial | $0200 | $78 (120 decimal, 5!) |
| Bubble Sort | $0100 | 12 23 34 45 56 67 78 89 |

## 💡 Tips for Learning

1. **Start Simple**: Begin with hello_world.asm
2. **Use Step Mode**: Watch how each instruction affects registers and memory
3. **Modify Examples**: Change values and observe results
4. **Add Comments**: Document your changes
5. **Experiment**: Try combining concepts from different examples

## 🎓 Learning Path

```
Hello World → Memory Copy → Fibonacci → Bubble Sort → Subroutine Demo
```

## 📖 Additional Resources

- See main README.md for instruction set reference
- Check [M6800 Programming Manual](http://www.bitsavers.org/components/motorola/6800/)
- Explore addressing modes documentation

## 🤝 Contributing Examples

Have a cool example program? We'd love to include it!

**Good example characteristics:**
- Well-commented code
- Demonstrates specific concept
- Includes expected results
- Reasonable execution time
- Educational value

See [CONTRIBUTING.md](../CONTRIBUTING.md) for guidelines.

---

Happy coding! 🎉
