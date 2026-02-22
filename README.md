<div align="center">

# 🖥️ M6800 Assembly IDE

### Professional Development Environment for Motorola 6800 Microprocessor

[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20macOS-lightgrey.svg)](https://github.com)
[![GitHub Stars](https://img.shields.io/github/stars/eceekkutlu/M6800-Assembly-IDE?style=social)](https://github.com/eceekkutlu/M6800-Assembly-IDE)

*A full-featured IDE that combines a powerful two-pass assembler with a cycle-accurate simulator for the legendary Motorola 6800 processor.*

[Features](#-features) • [Installation](#-installation) • [Quick Start](#-quick-start) • [Documentation](#-documentation) • [Contributing](#-contributing)

</div>

---

## 📋 Overview

M6800 Assembly IDE is a comprehensive development suite designed for learning, teaching, and developing assembly programs for the Motorola 6800 microprocessor. Built with modern development practices and featuring an intuitive graphical interface, it provides everything you need for 8-bit microprocessor programming.

### 🎯 Why M6800 Assembly IDE?

- **🎓 Educational**: Perfect for computer science students and retro computing enthusiasts
- **🔬 Research-Ready**: Accurate simulation for studying microprocessor architectures
- **💻 Developer-Friendly**: Modern IDE features with syntax highlighting and debugging tools
- **🚀 Performance**: Efficient two-pass assembler with real-time error detection
- **🎨 Modern UI**: Dark-themed interface with professional code editor

---

## ✨ Features

### 🛠️ Advanced Assembler
- **Two-Pass Assembly**: Accurate symbol resolution and code generation
- **Full M6800 Instruction Set**: Support for all 72 opcodes
- **Flexible Addressing Modes**: Immediate, Direct, Extended, Indexed, and Relative
- **Assembler Directives**: `ORG`, `EQU`, `FCB`, `FDB`, `RMB`, `FCC`, `END`
- **Smart Error Detection**: Line-by-line error reporting with detailed messages
- **Listing Generation**: Complete address/opcode/source mapping

### 🎮 Cycle-Accurate Simulator
- **Real-Time Execution**: Step-by-step or continuous run modes
- **CPU State Visualization**: Live updates of all registers and flags
- **64KB Memory Space**: Full addressable memory with hex viewer
- **Breakpoint Support**: Set breakpoints for advanced debugging
- **Interrupt Handling**: Accurate simulation of CPU behavior

### 💡 IDE Features
- **Syntax Highlighting**: Color-coded assembly instructions and directives
- **Line Numbers**: Easy code navigation
- **Code Statistics**: Real-time line, byte, and instruction counters
- **Keyboard Shortcuts**: Professional workflow with hotkeys
- **File Management**: Open, save, and manage assembly files
- **Memory Inspector**: Browse and search memory contents with ASCII view

### ⌨️ Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `Ctrl+N` | New File |
| `Ctrl+O` | Open File |
| `Ctrl+S` | Save File |
| `Ctrl+Shift+S` | Save As |
| `F5` | Assemble Code |
| `F6` | Load to Simulator |
| `F9` | Run Simulation |
| `F10` | Step Execute |
| `Ctrl+R` | Reset CPU |

---

## 🚀 Installation

### Prerequisites
- Python 3.8 or higher
- Tkinter (usually included with Python)

### Quick Install

```bash
# Clone the repository
git clone https://github.com/eceekkutlu/M6800-Assembly-IDE.git
cd M6800-Assembly-IDE

# Run the IDE
python main.py
```

### Windows
```cmd
python main.py
```

### Linux/macOS
```bash
python3 main.py
```

---

## 🎯 Quick Start

### 1. Write Your First Program

```assembly
        ORG  $0100          ; Start at address $0100

START   LDAA #$42           ; Load 66 into accumulator A
        LDAB #$08           ; Load 8 into accumulator B
        ABA                 ; Add B to A
        STAA $0200          ; Store result at $0200
        
LOOP    DECA                ; Decrement A
        BNE  LOOP           ; Branch if not zero
        
        SWI                 ; Software interrupt (halt)
        END
```

### 2. Assemble
- Press `F5` or click **⚙ Assemble**
- View hex code in the **Object Code** tab
- Check the **Listing/Mapping** for address-to-code correlation

### 3. Simulate
- Press `F6` or click **📥 Load** to load program into simulator
- Use **▶ Run** to execute continuously
- Use **⏯ Step** for single-instruction execution
- Monitor registers and memory in real-time

### 4. Debug
- Set breakpoints at specific addresses
- Examine memory contents
- Track register changes
- Analyze flag states (H, I, N, Z, V, C)

---

## 📖 Documentation

### Project Structure

```
M6800_SDK/
├── main.py                 # Application entry point
├── assembler/              # Assembler module
│   ├── assembler.py        # Main assembler logic
│   ├── lexical_analyzer.py # Tokenization
│   ├── syntax_analyzer.py  # Parsing
│   ├── symbol_table.py     # Symbol management
│   ├── opcode_table.py     # M6800 instruction set
│   └── code_generator.py   # Machine code generation
├── simulator/              # Simulator module
│   ├── simulator.py        # Simulation controller
│   ├── cpu.py              # CPU emulation
│   └── instruction_executor.py # Instruction execution
├── ui/                     # User interface
│   └── main_window.py      # Main GUI
└── utils/                  # Utilities
    └── error_handler.py    # Error management
```

### Supported Instructions

<details>
<summary><b>Accumulator Operations</b></summary>

`ABA`, `ADCA`, `ADCB`, `ADDA`, `ADDB`, `ANDA`, `ANDB`, `ASLA`, `ASLB`, `ASRA`, `ASRB`, `CBA`, `CLRA`, `CLRB`, `CMPA`, `CMPB`, `COMA`, `COMB`, `DAA`, `DECA`, `DECB`, `EORA`, `EORB`, `INCA`, `INCB`, `LDAA`, `LDAB`, `LSRA`, `LSRB`, `NEGA`, `NEGB`, `ORAA`, `ORAB`, `PSHA`, `PSHB`, `PULA`, `PULB`, `ROLA`, `ROLB`, `RORA`, `RORB`, `SBA`, `SBCA`, `SBCB`, `STAA`, `STAB`, `SUBA`, `SUBB`, `TAB`, `TBA`, `TSTA`, `TSTB`

</details>

<details>
<summary><b>Index Register & Stack Operations</b></summary>

`CPX`, `DEX`, `INX`, `LDX`, `STX`, `TSX`, `TXS`, `LDS`, `STS`

</details>

<details>
<summary><b>Branch Instructions</b></summary>

`BCC`, `BCS`, `BEQ`, `BGE`, `BGT`, `BHI`, `BLE`, `BLS`, `BLT`, `BMI`, `BNE`, `BPL`, `BRA`, `BSR`, `BVC`, `BVS`

</details>

<details>
<summary><b>Jump & Subroutine</b></summary>

`JMP`, `JSR`, `RTS`, `RTI`

</details>

<details>
<summary><b>System Instructions</b></summary>

`CLI`, `CLC`, `CLV`, `SEI`, `SEC`, `SEV`, `NOP`, `SWI`, `WAI`

</details>

### Assembler Directives

| Directive | Description | Example |
|-----------|-------------|---------|
| `ORG` | Set program origin address | `ORG $0100` |
| `EQU` | Define constant | `DELAY EQU $FF` |
| `FCB` | Form Constant Byte | `FCB $12, $34` |
| `FDB` | Form Double Byte (Word) | `FDB $ABCD` |
| `RMB` | Reserve Memory Bytes | `RMB 10` |
| `FCC` | Form Constant Characters | `FCC "Hello"` |
| `END` | End of program | `END` |

### Addressing Modes

```assembly
; Immediate - value directly in instruction
LDAA #$42

; Direct - 8-bit address (zero page)
LDAA $80

; Extended - 16-bit address
LDAA $FF00

; Indexed - address = X register + offset
LDAA $10,X

; Relative - for branches (offset from PC)
BNE LOOP
```

---

## 🖼️ Screenshots

### Main IDE Interface
![Main Window](docs/screenshots/main_window.png)

*Professional IDE with split-panel design: code editor on the left, simulator controls and state visualization on the right.*

### Code Editor with Syntax Highlighting
![Code Editor](docs/screenshots/code_editor.png)

*Dark-themed editor with color-coded instructions, directives, comments, and line numbers.*

### Listing & Error Detection
![Listing View](docs/screenshots/listing_view.png)

*Complete address-to-code mapping with inline error reporting.*

### CPU State & Memory Viewer
![Simulator](docs/screenshots/simulator.png)

*Real-time register updates and memory inspection with hex/ASCII view.*

---

## 🧪 Example Programs

### Example 1: Simple Counter
```assembly
        ORG  $0000
        
COUNT   EQU  $10            ; Counter limit
        
START   LDAA #COUNT         ; Initialize counter
LOOP    DECA                ; Decrement
        BNE  LOOP           ; Continue if not zero
        SWI                 ; Done
        END
```

### Example 2: Memory Block Copy
```assembly
        ORG  $0100

SOURCE  EQU  $1000          ; Source address
DEST    EQU  $2000          ; Destination address
SIZE    EQU  $20            ; Block size

        LDX  #SOURCE        ; X points to source
        LDAB #SIZE          ; B = counter
        
COPY    LDAA 0,X            ; Load from source
        STAA DEST-SOURCE,X  ; Store to destination
        INX                 ; Next byte
        DECB                ; Decrement counter
        BNE  COPY           ; Continue if not done
        
        SWI
        END
```

### Example 3: Subroutine Call
```assembly
        ORG  $0200

MAIN    LDAA #$05
        JSR  DOUBLE         ; Call subroutine
        STAA $0300
        SWI

DOUBLE  ASLA                ; Multiply by 2
        RTS                 ; Return
        
        END
```

---

## 🛣️ Roadmap

- [x] Two-pass assembler
- [x] Full M6800 instruction set
- [x] CPU simulator with breakpoints
- [x] Syntax highlighting
- [x] Memory viewer
- [ ] Export to Intel HEX format
- [ ] Macro support
- [ ] Watch expressions
- [ ] Instruction cycle timing display
- [ ] Peripheral simulation (PIA, ACIA)
- [ ] Plugin system

---

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add some AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Development Setup
```bash
git clone https://github.com/eceekkutlu/M6800-Assembly-IDE.git
cd M6800-Assembly-IDE
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
```

---

## 📚 Resources

- [Motorola M6800 Programming Reference Manual](http://www.bitsavers.org/components/motorola/6800/)
- [M6800 Instruction Set Quick Reference](http://www.textfiles.com/programming/CARDS/6800)
- [Microprocessor Architecture Overview](https://en.wikipedia.org/wiki/Motorola_6800)

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Ece Kutlu**
- GitHub: [@eceekkutlu](https://github.com/eceekkutlu)
- Project: [M6800-Assembly-IDE](https://github.com/eceekkutlu/M6800-Assembly-IDE)

---

## 🙏 Acknowledgments

- Motorola Inc. for the iconic 6800 microprocessor
- The retro computing community for keeping classic architectures alive
- All contributors who have helped improve this project

---


### ⭐ Star this repository if you find it useful!

**Made with ❤️ for retro computing enthusiasts and assembly language learners**

[⬆ Back to Top](#-m6800-assembly-ide)

</div>

# -M6800-Assembly-IDE
