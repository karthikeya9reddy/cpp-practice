# C++ Practice

A collection of standalone C++ learning programs, tutorial exercises and small console projects.

## Find an exercise

| Folder | What it contains |
| --- | --- |
| [Concepts in C++](concepts%20in%20c%2B%2B/) | Numbered tutorials from introductory syntax to standard-library algorithms and function objects. |
| [C++ programs](c%2B%2B%20programs/) | Short standalone practice programs. |
| [Basic projects](basic%20projects%20c%2B%2B/) | Console exercises such as a calculator, a banking simulation and a game. |
| [Cheat sheet](c%2B%2B%20cheat%20sheet/) | Reference material for revision. |

## Compile one program

Install a C++ compiler such as GCC (g++) or Clang, then open a terminal in the repository. Each exercise can contain its own `main()`, so compile individual files instead of linking all tutorials together.

```bash
g++ -std=c++17 -Wall -Wextra -pedantic "concepts in c++/tut66.cpp" -o tut66
./tut66
```

In PowerShell use `-o tut66.exe` and run `.\tut66.exe`. The function-object example sorts all six integers in descending order; the expected output is:

```text
73
54
7
4
2
1
```

## Calculator regression checks

From the repository root, run the [calculator smoke script](tests/calculator-smoke.sh) in Bash (Git Bash or WSL on Windows):

```bash
bash tests/calculator-smoke.sh
```

The script compiles the console calculator in a temporary folder and checks four arithmetic operations plus invalid numeric input, missing/invalid operators and division by zero. Errors return a nonzero exit status instead of producing an invalid result.

## Revision approach

Predict the output before running each example. Change one input, test an edge case and explain the result. Start with [tut1.cpp](concepts%20in%20c%2B%2B/tut1.cpp), then progress through the numbered lessons. Some older examples intentionally illustrate simple beginner approaches; they are exercises rather than production-quality programs. The bank simulation is fictional and should never be used with real credentials or money.
