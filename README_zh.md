# 考研数学 // TEX 工作流

**中文** | [English](README.md)

一个专为考研数学备考设计的极简主义、双模式 LaTeX 模板系统。

本仓库提供了一套流线型的排版解决方案，旨在将“复习”与“自测”两个过程彻底分离。只需在主文件中切换文档类（Document Class），即可瞬间将详尽的错题解析本转换为干净、无干扰的自测练习卷。

## 📂 架构设计

本系统由两个可无缝切换的 LaTeX 文档类组成：

### 1. `kaoyanmath.cls` (完美完整版)
核心复习模板。它能够完整编译错题的整个生命周期，采用高对比度的黑白工业风设计，最大程度减少视觉疲劳。
* **题目环境 (自动编号)：** 锐利的直角边框与高对比度标题栏。
* **思路与解答环境：** 结构清晰，专为思路拆解和严格的数学推导设计。
* **错误分析 (Pitfall)：** 采用圆角与浅灰色背景的柔和设计，用于醒目地记录思维陷阱和易错点。

### 2. `wrongbookghost.cls` (隐身自测版)
自测专用模板。通过引入 `environ` 宏包，该文档类在底层充当过滤器。它**仅**渲染题目本身，并完全“吞噬”屏蔽掉 `method`、`mathsolution` 以及 `pitfall` 环境。
* **零代码冗余：** 无需手动注释、隐藏或删除任何解析代码，直接编译即可生成用于测试的纯净版试卷。

## ⚙️ 环境依赖

确保您的 TeX 发行版 (如 TeX Live 或 MiKTeX) 已安装以下宏包：
* `ctex` (基于 `ctexbook`)
* `geometry`, `amsmath`, `amssymb`, `amsthm`, `bm`
* `tcolorbox`, `xcolor`, `fontawesome5`, `tikz`, `pgfplots`
* `environ` (隐身版实现核心拦截机制的必备宏包)
* `xeCJK` (需配合 XeLaTeX 引擎使用)

**字体要求：**
模板预设了以下字体。可以在 `./Fonts` 文件夹中找到相应的字体，或根据个人需求直接在 `.cls` 文件中替换为您本地的字体：
* 方正书宋 (FZShuSong-Z01) / 方正楷体 (FZKai-Z03) / 方正黑体 (FZHei-B01) / 方正仿宋 (FZFangSong-Z02)
* 思源宋体 (Source Han Serif SC) / 思源黑体 (Source Han Sans SC)

## 🚀 使用指南

新建您的 `.tex` 主文件，并根据当前需求选择文档类。

```latex
% 当需要生成无答案的纯净测试卷时，只需将其替换为 \documentclass{wrongbookghost}
\documentclass{kaoyanmath}

\begin{document}

\begin{mathproblem}{考点名称 / 核心概念}
    这里输入题目的具体内容...
\end{mathproblem}

\begin{method}
    在这里简明扼要地写出解题的基本思路、使用的技巧以及需要留心的陷阱。需要强调的部分请使用 \textbf{粗体文字}。
\end{method}

\begin{mathsolution}
    这里是题目的标准解答步骤和最终答案。
\end{mathsolution}

\begin{pitfall}
    在这里分析错误原因，简洁地记录为什么会做错。
\end{pitfall}

\end{document}