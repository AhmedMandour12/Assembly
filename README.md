<div align="center">

# 🖥️ OS Simulation

### A tiny command-line operating system written in pure x86 Assembly

**Login screen · Command shell · Calculator · Notepad · Book · Guess The Number · XO Game**

<br>

![Language](https://img.shields.io/badge/Language-Assembly-orange?style=for-the-badge)
![CPU](https://img.shields.io/badge/CPU-Intel%208086-blue?style=for-the-badge)
![Assembler](https://img.shields.io/badge/Assembler-TASM-green?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-DOS-lightgrey?style=for-the-badge)
![Version](https://img.shields.io/badge/Version-1.2-brightgreen?style=for-the-badge)
![Team](https://img.shields.io/badge/Team-3%20Developers-purple?style=for-the-badge)

</div>

---

## 📑 Table of Contents

- [About](#-about)
- [Preview](#-preview)
- [Features](#-features)
- [Commands](#-commands)
- [Applications](#-applications)
  - [Calculator](#-calculator)
  - [Notepad](#-notepad)
  - [Book](#-book)
  - [Guess The Number](#-guess-the-number)
  - [XO Game](#-xo-game)
- [Architecture](#%EF%B8%8F-architecture)
- [Shared Routines](#-shared-routines)
- [Project Structure](#-project-structure)
- [Build and Run](#-build-and-run)
- [Adding a New Command](#-adding-a-new-command)
- [Team](#-team)

---

## 📖 About

**OS Simulation** is a 16-bit, DOS-based mini operating system built entirely in **8086 Assembly** using **TASM**.
It simulates the core experience of a real OS: a protected login, a command shell, and a set of built-in applications —
all organized into separate modules that communicate through `PUBLIC` / `EXTRN` declarations.

> 🎯 The goal of the project is to practice low-level programming concepts: DOS & BIOS interrupts,
> string handling, signed arithmetic, modular linking, and screen/keyboard control.

---

## 👀 Preview

```text
======================================================
                 OS SIMULATION v1.2
======================================================
             Welcome to OS Simulation!

Username : Admin
Password : ****

==============================
HELP      CALC      NOTEPAD
BOOK      GUESS     XO
TIME      STATUS    CLEAR
LOGOUT    EXIT
==============================

OSS> _
```

---

## ✨ Features

| | Feature | Details |
|:-:|:--|:--|
| 🔐 | **Login system** | Password masking with `*`, system locks after **3** wrong attempts |
| ⌨️ | **Command shell** | `OSS>` prompt with **case-insensitive** commands |
| 🧮 | **Calculator** | `+` `−` `×` `÷` with negative numbers and 32-bit results |
| 📝 | **Notepad** | Simple text editor inside the system |
| 📚 | **Book** | Built-in book module |
| 🎮 | **Guess The Number** | Mini game with hints and limited tries |
| ❌⭕ | **XO Game** | Classic Tic-Tac-Toe on a 3×3 board |
| 🕒 | **System time** | Live clock in `HH:MM:SS` format |
| 🧩 | **Modular design** | Every component lives in its own file and is linked together |

---

## 📟 Commands

| Command | Description |
|:--|:--|
| `HELP` | Show the help menu |
| `CALC` | Open the calculator |
| `NOTEPAD` | Open the notepad |
| `BOOK` | Open the book module |
| `GUESS` | Play Guess The Number |
| `XO` | Play the XO (Tic-Tac-Toe) game |
| `TIME` | Display the current time (`HH:MM:SS`) |
| `STATUS` | Show login status and attempts used |
| `CLEAR` | Clear the screen |
| `LOGOUT` | Log out and return to the login screen |
| `EXIT` | Exit the system and return to DOS |

> 🔑 **Default credentials:** `Admin` / `1234` — *case-sensitive*

---

## 🧰 Applications

### 🧮 Calculator

Type `CALC` at the prompt. The calculator performs **one operation**, waits for a key press, then returns to the system screen.

```text
================================
       Welcome To Calculator
================================

1. Addition
2. Subtraction
3. Multiplication
4. Division
5. Exit

Choose an operation: 3

Enter first number: 9999
Enter second number: 9999

Result: 99980001

Press any key to go back...
```

| Detail | Value |
|:--|:--|
| Input range | `-9999` → `9999` |
| Result size | 32-bit signed |
| Division | Integer quotient only |
| Error handling | Invalid number · Invalid choice · Division by zero |

---

### 📝 Notepad

Type `NOTEPAD` to open a simple text editor where you can write text directly on screen,
then return to the shell when you're done.

---

### 📚 Book

Type `BOOK` to open the book module.

---

### 🎮 Guess The Number

Type `GUESS`. The system picks a random number from **1 to 100** and you have **4 tries** to find it.

| Rule | Value |
|:--|:--|
| Range | `1` → `100` |
| Tries | `4` |
| Hints | `Too LOW` / `Too HIGH` after each guess |
| Quit | Press `Q` |

---

### ❌⭕ XO Game

Type `XO` to play classic **Tic-Tac-Toe** on a 3×3 board.
Players take turns placing `X` and `O`; the first to line up three marks in a row, column, or diagonal wins.

```text
 1 | 2 | 3
---+---+---
 4 | 5 | 6
---+---+---
 7 | 8 | 9
```

---

## ⚙️ Architecture

```mermaid
flowchart TD
    A[Main.asm] --> B[KernelStart]
    B --> C[Login]
    C -->|3 wrong attempts| X[🔒 System Locked]
    C -->|success| D[ShowPrompt]
    D --> E[ReadCommand]
    E --> F[ExecuteCommand]
    F -->|"HELP · TIME · STATUS · CLEAR"| D
    F -->|CALC| H[Calc.asm]
    F -->|NOTEPAD| N[Notepad.asm]
    F -->|BOOK| K[Book.asm]
    F -->|GUESS| G[Guess.asm]
    F -->|XO| O[xo.asm]
    H --> D
    N --> D
    K --> D
    G --> D
    O --> D
    F -->|LOGOUT| C
    F -->|EXIT| Z[Back to DOS]
```

---

## 🔗 Shared Routines

| Routine | Defined in | Description |
|:--|:--|:--|
| `PrintString` | `Kernel.asm` | Print a `$`-terminated string |
| `PrintChar` | `Kernel.asm` | Print the character in `DL` |
| `PrintNewLine` | `Kernel.asm` | Print `CR` + `LF` |
| `ClearScrean` | `Kernel.asm` | Clear the screen and reset the cursor |
| `ReadInput` | `Auth.asm` | Read a line — `BX` = buffer, `CX` = max length, `DH = 1` shows stars |
| `CompareString` | `Command.asm` | Compare two strings — `CL = 1` for case-sensitive |
| `ReloadScreen` | `Command.asm` | Clear the screen, then show the welcome message and commands |

---

## 📁 Project Structure

```text
📦 OS-Simulation
 ┣ 📜 Main.asm      → Entry point + shared data
 ┣ 📜 Kernel.asm    → Main loop + print / clear routines
 ┣ 📜 Auth.asm      → Login, logout, ReadInput
 ┣ 📜 Command.asm   → Command parser + executor
 ┣ 📜 Calc.asm      → Calculator
 ┣ 📜 Notepad.asm   → Notepad
 ┣ 📜 Book.asm      → Book module
 ┣ 📜 Guess.asm     → Guess The Number game
 ┣ 📜 xo.asm        → XO (Tic-Tac-Toe) game
 ┣ 📜 DEFINE.INC    → Shared constants
 ┗ 📜 README.md     → Documentation
```

---

## 🚀 Build and Run

> **Requirements:** Turbo Assembler (`TASM`), Turbo Link (`TLINK`), and a DOS environment
> (DOSBox or GUI Turbo Assembler).

**1️⃣ Assemble every source file** — `DEFINE.INC` is included automatically

```bash
tasm Main.asm
tasm Kernel.asm
tasm Auth.asm
tasm Command.asm
tasm Calc.asm
tasm Notepad.asm
tasm Book.asm
tasm Guess.asm
tasm xo.asm
```

**2️⃣ Link everything into one executable** — `Main` must come first

```bash
tlink Main+Kernel+Command+Auth+Calc+Notepad+Book+Guess+xo
```

**3️⃣ Run**

```bash
Main
```

> 💡 After changing a single file, re-assemble only that file, then run `tlink` again.

---

## ➕ Adding a New Command

<details>
<summary><b>Click to expand the steps</b></summary>

<br>

1. In `Command.asm`, add the command string in `.data`:
   ```asm
   cmdMyCmd DB 'MYCMD$'
   ```
2. In the `.code` section, declare your procedure:
   ```asm
   EXTRN MyProc:Near
   ```
3. In `ExecuteCommand`, add a compare block (copy any existing one) that jumps to `MyCmdCommand`.
4. Add the label:
   ```asm
   MyCmdCommand:
       Call MyProc
       JMP Finish
   ```
5. Mark `MyProc` as `PUBLIC` in its own file and add that file to the `tlink` line.
6. Add the command name to `helpMsg` and `commandsString`.

</details>

---

## 👥 Team

<div align="center">

| <img src="https://github.com/AhmedMandour12.png" width="90"><br>**Ahmed Mandour** | <img src="https://github.com/MoazAbdulsalam.png" width="90"><br>**Moaz Abdulsalam** | <img src="https://github.com/HebaallahMahmoud.png" width="90"><br>**Heba Allah Mahmoud** |
|:-:|:-:|:-:|
| [![GitHub](https://img.shields.io/badge/GitHub-AhmedMandour12-181717?style=flat&logo=github)](https://github.com/AhmedMandour12) | [![GitHub](https://img.shields.io/badge/GitHub-MoazAbdulsalam-181717?style=flat&logo=github)](https://github.com/MoazAbdulsalam) | [![GitHub](https://img.shields.io/badge/GitHub-HebaallahMahmoud-181717?style=flat&logo=github)](https://github.com/HebaallahMahmoud) |

<br>

⭐ **If you like this project, give it a star!** ⭐

</div>
