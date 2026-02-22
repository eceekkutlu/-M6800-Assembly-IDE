#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
M6800 Assembly IDE - Professional Development Environment
==========================================================

A full-featured IDE for Motorola 6800 microprocessor development,
combining a powerful two-pass assembler with a cycle-accurate simulator.

Features:
    - Two-pass assembler with full M6800 instruction set
    - Real-time CPU simulation with debugging
    - Syntax highlighting and code statistics
    - Memory visualization and inspection
    - Breakpoint support for debugging
    - Professional dark-themed UI

Author: Your Name
License: MIT
Version: 2.0
"""

import tkinter as tk
from ui.main_window import MainWindow # MainWindow sınıfını import et

if __name__ == "__main__":
    # Python'un modül arama yoluna proje kök dizinini eklemek
    # bazen gerekebilir, özellikle alt paketlerden import yaparken.
    # Ama eğer `m6800_sdk` klasöründen `python main.py` olarak çalıştırırsanız
    # ve `ui` bir paketse (__init__.py içeriyorsa) sorun olmamalı.
    # import sys
    # import os
    # sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '.')))

    root = tk.Tk()
    app = MainWindow(root)
    root.mainloop()
