# KAOYAN MATH // TEX WORKFLOW

[中文](README_zh.md) | **English**

A minimalist, dual-mode LaTeX template system engineered specifically for Chinese postgraduate entrance examination (KaoYan) mathematics preparation. 

This repository provides a streamlined typesetting solution designed to separate the review process from the testing process. By simply swapping the document class, you can instantly convert a comprehensive study guide into a clean, distraction-free practice paper.

## 📂 Architecture

The system consists of two interchangeable LaTeX document classes:

### 1. `kaoyanmath.cls` (The Perfect Version)
The core review template. It compiles the full lifecycle of a mistake, featuring a high-contrast black-and-white industrial aesthetic to minimize visual fatigue.
* **Problem Environment (Auto-numbered):** Sharp corners with high-contrast headers.
* **Method & Solution Environments:** Delineated structure designed for strategic breakdowns and rigorous mathematical proofs.
* **Pitfall Analysis:** A softer design with rounded corners and a light-gray background to prominently record cognitive traps and common mistakes.

### 2. `wrongbookghost.cls` (The Ghost Version)
The testing template. Utilizing the `environ` package, this class acts as a filter at the core level. It renders *only* the problem statements while completely "swallowing" and hiding the `method`, `mathsolution`, and `pitfall` environments. 
* **Zero Code Duplication:** No need to manually comment out, hide, or delete any explanation code. Direct compilation generates a clean test paper for practicing.

## ⚙️ Environment Dependencies

Ensure your TeX distribution (e.g., TeX Live or MiKTeX) has the following packages installed:
* `ctex` (based on `ctexbook`)
* `geometry`, `amsmath`, `amssymb`, `amsthm`, `bm`
* `tcolorbox`, `xcolor`, `fontawesome5`, `tikz`, `pgfplots`
* `environ` (Crucial for the Ghost version's overriding mechanics)
* `xeCJK` (Requires XeLaTeX compiler)

**Font Requirements:**
The templates are pre-configured with the following fonts. You can find the corresponding font files in the `./Fonts` directory, or modify the `.cls` files to match your local system fonts:
* FZShuSong-Z01 / FZKai-Z03 / FZHei-B01 / FZFangSong-Z02
* Source Han Serif SC / Source Han Sans SC

## 🚀 Usage Guide

Create your `.tex` main file and choose your desired document class. 

```latex
% Switch to \documentclass{wrongbookghost} to hide solutions and generate a clean test paper.
\documentclass{kaoyanmath}

\begin{document}

\begin{mathproblem}{Knowledge Point / Core Concept}
    Here is the problem content...
\end{mathproblem}

\begin{method}
    Briefly outline the approach, necessary techniques, and potential traps here. Use \textbf{bold text} for emphasis.
\end{method}

\begin{mathsolution}
    Step-by-step mathematical derivation and final answer. 
\end{mathsolution}

\begin{pitfall}
    Analyze the reason for failure or conceptual misunderstanding here.
\end{pitfall}

\end{document}