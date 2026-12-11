<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0f2027,50:203a43,100:2c5364&height=200&section=header&text=OS%20Simulation&fontSize=60&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=A%20Mini%20Operating%20System%20in%20Pure%208086%20Assembly&descAlignY=58&descSize=18" width="100%"/>

<a href="#">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=22&pause=1000&color=36BCF7&center=true&vCenter=true&width=600&lines=Login+%E2%80%A2+Shell+%E2%80%A2+Apps+%E2%80%A2+Games;Built+from+scratch+in+x86+Assembly;No+libraries.+Just+registers+%26+interrupts." alt="Typing SVG" />
</a>

<br><br>

![Language](https://img.shields.io/badge/Language-Assembly-E34F26?style=for-the-badge&logo=assemblyscript&logoColor=white)
![CPU](https://img.shields.io/badge/CPU-Intel%208086-0071C5?style=for-the-badge&logo=intel&logoColor=white)
![Assembler](https://img.shields.io/badge/Assembler-TASM-2E8B57?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-MS--DOS-555555?style=for-the-badge&logo=windows95&logoColor=white)
![Version](https://img.shields.io/badge/Version-1.2-brightgreen?style=for-the-badge)

![Modules](https://img.shields.io/badge/Modules-9-blueviolet?style=flat-square)
![Apps](https://img.shields.io/badge/Built--in%20Apps-5-orange?style=flat-square)
![Commands](https://img.shields.io/badge/Commands-11-informational?style=flat-square)
![Team](https://img.shields.io/badge/Team-3%20Developers-ff69b4?style=flat-square)

<br>

[**Overview**](#-overview) •
[**Features**](#-features) •
[**Commands**](#-commands) •
[**Apps**](#-built-in-applications) •
[**Architecture**](#%EF%B8%8F-architecture) •
[**Quick Start**](#-quick-start) •
[**Team**](#-team)

</div>

---

## 📖 Overview

**OS Simulation** is a 16-bit, DOS-based mini operating system written entirely in **Intel 8086 Assembly** and assembled with **TASM**.

It recreates the core experience of a real operating system — a **secure login**, an **interactive command shell**, and a suite of **built-in applications** — while keeping the codebase fully **modular**: each subsystem lives in its own source file and communicates with the others through `PUBLIC` / `EXTRN` symbols, linked into a single executable.

<table>
<tr>
<td width="50%" valign="top">

### 🎯 Project Goals
- Master low-level programming on the 8086
- Work directly with **DOS & BIOS interrupts**
- Build a clean, **multi-file modular** design
- Handle signed arithmetic and string parsing manually

</td>
<td width="50%" valign="top">

### 🧠 Concepts Practiced
- Registers, stack & procedures
- Keyboard input & screen output
- 16/32-bit signed arithmetic
- Linking separate object modules

</td>
</tr>
</table>

<p align="right"><a href="#top">⬆ Back to top</a></p>

---

## 👀 Preview

```text
╔════════════════════════════════════════════════════╗
║                 OS SIMULATION v1.2                 ║
╠════════════════════════════════════════════════════╣
║             Welcome to OS Simulation!              ║
╚════════════════════════════════════════════════════╝

  Username : Admin
  Password : ****

  ┌──────────────────────────────────┐
  │  HELP      CALC      NOTEPAD     │
  │  BOOK      GUESS     XO          │
  │  TIME      STATUS    CLEAR       │
  │  LOGOUT    EXIT                  │
  └──────────────────────────────────┘

OSS> _
```

---

## ✨ Features

<table>
<tr>
<td align="center" width="33%">
<h3>🔐</h3>
<b>Secure Login</b><br>
<sub>Password masking with <code>*</code><br>System locks after 3 failed attempts</sub>
</td>
<td align="center" width="33%">
<h3>⌨️</h3>
<b>Command Shell</b><br>
<sub><code>OSS&gt;</code> prompt<br>Case-insensitive commands</sub>
</td>
<td align="center" width="33%">
<h3>🧮</h3>
<b>Calculator</b><br>
<sub>4 operations · negative numbers<br>32-bit signed results</sub>
</td>
</tr>
<tr>
<td align="center">
<h3>📝</h3>
<b>Notepad</b><br>
<sub>Write text directly<br>inside the system</sub>
</td>
<td align="center">
<h3>📚</h3>
<b>Book</b><br>
<sub>Built-in book module</sub>
</td>
<td align="center">
<h3>🎮</h3>
<b>Guess The Number</b><br>
<sub>1–100 · 4 tries<br>Smart LOW / HIGH hints</sub>
</td>
</tr>
<tr>
<td align="center">
<h3>❌⭕</h3>
<b>XO Game</b><br>
<sub>Classic Tic-Tac-Toe<br>on a 3×3 board</sub>
</td>
<td align="center">
<h3>🕒</h3>
<b>System Clock</b><br>
<sub>Live time in<br><code>HH:MM:SS</code></sub>
</td>
<td align="center">
<h3>🧩</h3>
<b>Modular Design</b><br>
<sub>9 independent modules<br>linked into one EXE</sub>
</td>
</tr>
</table>

<p align="right"><a href="#top">⬆ Back to top</a></p>

---

## 📟 Commands

| Category | Command | Description |
|:--|:--|:--|
| 📌 **System** | `HELP` | Show the help menu |
| | `TIME` | Display the current time (`HH:MM:SS`) |
| | `STATUS` | Show login status and attempts used |
| | `CLEAR` | Clear the screen |
| 🧰 **Apps** | `CALC` | Open the calculator |
| | `NOTEPAD` | Open the notepad |
| | `BOOK` | Open the book module |
| 🎮 **Games** | `GUESS` | Play Guess The Number |
| | `XO` | Play XO (Tic-Tac-Toe) |
| 🔑 **Session** | `LOGOUT` | Log out and return to the login screen |
| | `EXIT` | Shut down and return to DOS |

> [!TIP]
> Commands are **case-insensitive** — `calc`, `Calc`, and `CALC` all work.

> [!IMPORTANT]
> **Default credentials:** `Admin` / `1234` — the login is **case-sensitive**.

<p align="right"><a href="#top">⬆ Back to top</a></p>

---

## 🧰 Built-in Applications

<details open>
<summary><h3>🧮 Calculator</h3></summary>

Performs **one operation**, waits for a key press, then returns to the shell.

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
Enter first number : 9999
Enter second number: 9999

Result: 99980001

Press any key to go back...
```

| Specification | Value |
|:--|:--|
| Input range | `-9999` → `9999` |
| Result size | 32-bit signed |
| Division | Integer quotient |
| Error handling | Invalid number · Invalid choice · Division by zero |

</details>

<details>
<summary><h3>📝 Notepad</h3></summary>

Type `NOTEPAD` to open a simple text editor, write directly on screen, then return to the shell when you're done.

</details>

<details>
<summary><h3>📚 Book</h3></summary>

Type `BOOK` to open the book module.

</details>

<details>
<summary><h3>🎮 Guess The Number</h3></summary>

The system picks a random number and you try to find it.

| Rule | Value |
|:--|:--|
| Range | `1` → `100` |
| Attempts | `4` |
| Hints | `Too LOW` / `Too HIGH` |
| Quit | Press `Q` |

</details>

<details>
<summary><h3>❌⭕ XO Game</h3></summary>

Classic **Tic-Tac-Toe** — players take turns placing `X` and `O`.
First to line up three marks in a row, column, or diagonal wins.

```text
  1 │ 2 │ 3
 ───┼───┼───
  4 │ 5 │ 6
 ───┼───┼───
  7 │ 8 │ 9
```

</details>

<p align="right"><a href="#top">⬆ Back to top</a></p>

---

## ⚙️ Architecture

```mermaid
flowchart TD
    A([▶ Main.asm]) --> B[KernelStart]
    B --> C{🔐 Login}
    C -->|3 failed attempts| X[🔒 System Locked]
    C -->|success| D[ShowPrompt]
    D --> E[ReadCommand]
    E --> F{ExecuteCommand}

    F -->|HELP · TIME · STATUS · CLEAR| D

    subgraph APPS [🧰 Applications]
        H[🧮 Calc.asm]
        N[📝 Notepad.asm]
        K[📚 Book.asm]
    end

    subgraph GAMES [🎮 Games]
        G[🎯 Guess.asm]
        O[❌⭕ xo.asm]
    end

    F --> APPS
    F --> GAMES
    APPS --> D
    GAMES --> D

    F -->|LOGOUT| C
    F -->|EXIT| Z([⏹ Back to DOS])
```

### 🔗 Shared Routines

| Routine | Module | Purpose |
|:--|:--|:--|
| `PrintString` | `Kernel.asm` | Print a `$`-terminated string |
| `PrintChar` | `Kernel.asm` | Print the character in `DL` |
| `PrintNewLine` | `Kernel.asm` | Print `CR` + `LF` |
| `ClearScrean` | `Kernel.asm` | Clear the screen and reset the cursor |
| `ReadInput` | `Auth.asm` | Read a line — `BX` = buffer, `CX` = max length, `DH = 1` masks input |
| `CompareString` | `Command.asm` | Compare two strings — `CL = 1` for case-sensitive |
| `ReloadScreen` | `Command.asm` | Redraw the welcome screen and command list |

### 📁 Project Structure

```text
📦 OS-Simulation
 ┣ 📂 Core
 ┃ ┣ 📜 Main.asm       → Entry point + shared data
 ┃ ┣ 📜 Kernel.asm     → Main loop + print / clear routines
 ┃ ┣ 📜 Auth.asm       → Login, logout, ReadInput
 ┃ ┣ 📜 Command.asm    → Command parser + dispatcher
 ┃ ┗ 📜 DEFINE.INC     → Shared constants
 ┣ 📂 Applications
 ┃ ┣ 📜 Calc.asm       → Calculator
 ┃ ┣ 📜 Notepad.asm    → Notepad
 ┃ ┗ 📜 Book.asm       → Book module
 ┣ 📂 Games
 ┃ ┣ 📜 Guess.asm      → Guess The Number
 ┃ ┗ 📜 xo.asm         → XO (Tic-Tac-Toe)
 ┗ 📜 README.md
```

> [!NOTE]
> Folders above are a **logical grouping** — all files live in the repository root.

<p align="right"><a href="#top">⬆ Back to top</a></p>

---

## 🚀 Quick Start

### 📋 Requirements

| Tool | Purpose |
|:--|:--|
| **TASM** | Turbo Assembler — assembles `.asm` → `.obj` |
| **TLINK** | Turbo Link — links `.obj` files → `.exe` |
| **DOSBox** / **GUI Turbo Assembler** | DOS environment to run the program |

### 🖥️ Running in DOSBox

```bash
mount c C:\path\to\OS-Simulation
c:
```

### 🔨 Build

**1️⃣ Assemble all modules** — `DEFINE.INC` is included automatically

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

**2️⃣ Link into a single executable** — `Main` must come first

```bash
tlink Main+Kernel+Command+Auth+Calc+Notepad+Book+Guess+xo
```

**3️⃣ Run**

```bash
Main
```

> [!TIP]
> After editing a single module, re-assemble **only that file** and run `tlink` again.

<p align="right"><a href="#top">⬆ Back to top</a></p>

---

## ➕ Extending the System

<details>
<summary><b>How to add a new command — step by step</b></summary>

<br>

**1.** In `Command.asm`, add the command string in `.data`:
```asm
cmdMyCmd DB 'MYCMD$'
```

**2.** In the `.code` section, declare your procedure:
```asm
EXTRN MyProc:Near
```

**3.** In `ExecuteCommand`, add a compare block (copy any existing one) that jumps to `MyCmdCommand`.

**4.** Add the handler label:
```asm
MyCmdCommand:
    Call MyProc
    JMP  Finish
```

**5.** Mark `MyProc` as `PUBLIC` in its own module and add the file to the `tlink` line.

**6.** Add the command name to `helpMsg` and `commandsString`.

</details>

---

## 🗺️ Roadmap

- [x] Login system with masked password & lockout
- [x] Command shell with case-insensitive parsing
- [x] Calculator with signed 32-bit results
- [x] Guess The Number game
- [x] XO game
- [x] Notepad
- [x] Book module
- [ ] Multiple user accounts
- [ ] Save Notepad content to a file

---

## 👥 Team

<div align="center">

<table>
<tr>
<td align="center" width="200">
<a href="https://github.com/AhmedMandour12">
<img src="https://github.com/AhmedMandour12.png" width="100" style="border-radius:50%"><br>
<b>Ahmed Mandour</b>
</a><br>
<a href="https://github.com/AhmedMandour12"><img src="https://img.shields.io/badge/GitHub-181717?style=flat&logo=github&logoColor=white"></a>
</td>
<td align="center" width="200">
<a href="https://github.com/MoazAbdulsalam">
<img src="https://github.com/MoazAbdulsalam.png" width="100" style="border-radius:50%"><br>
<b>Moaz Abdulsalam</b>
</a><br>
<a href="https://github.com/MoazAbdulsalam"><img src="https://img.shields.io/badge/GitHub-181717?style=flat&logo=github&logoColor=white"></a>
</td>
<td align="center" width="200">
<a href="https://github.com/HebaallahMahmoud">
<img src="https://github.com/HebaallahMahmoud.png" width="100" style="border-radius:50%"><br>
<b>Heba Allah Mahmoud</b>
</a><br>
<a href="https://github.com/HebaallahMahmoud"><img src="https://img.shields.io/badge/GitHub-181717?style=flat&logo=github&logoColor=white"></a>
</td>
</tr>
</table>

<br>

### ⭐ If you found this project interesting, consider giving it a star!

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:2c5364,50:203a43,100:0f2027&height=120&section=footer" width="100%"/>

</div>
