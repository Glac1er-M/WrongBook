\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{wrongbookghost}[2026/03/14 Kaoyan Math - Ghost Version (Problem Only)]

% 基础设置
\LoadClass[fontset=none, a4paper, oneside]{ctexbook}

% 必要宏包
\RequirePackage{geometry}
\RequirePackage{enumitem}
\RequirePackage{amsmath, amssymb, amsthm, bm}
\RequirePackage{tcolorbox}
\RequirePackage{xcolor}
\RequirePackage{fontawesome5}
\RequirePackage{environ} % 核心宏包：用于拦截环境内容
\RequirePackage{xeCJK}
\RequirePackage{tikz}
\RequirePackage{pgfplots}
\geometry{left=2cm, right=2cm, top=2.5cm, bottom=2.5cm}
\RequirePackage[colorlinks=true, linkcolor=black!90, anchorcolor=blue]{hyperref}
% 定义字体族\setCJKmainfont{FZShuSong-Z01}[BoldFont={Source Han Serif SC SemiBold}, ItalicFont=FZKai-Z03]
\setCJKmainfont{FZShuSong-Z01}[BoldFont={Source Han Serif SC SemiBold}, ItalicFont=FZKai-Z03]
\setCJKsansfont{FZHei-B01}[BoldFont={Source Han Sans SC Medium}]
\setCJKmonofont{FZFangSong-Z02}
% 定义字体族
\newCJKfontfamily\ST{FZShuSong-Z01}[BoldFont={Source Han Serif SC SemiBold}]
\newCJKfontfamily\xbsong{Source Han Serif SC SemiBold} % 小标宋 
\newCJKfontfamily\dbsong{Source Han Serif SC Bold} % 大标宋
\newCJKfontfamily\cusong{Source Han Serif SC Heavy} % 粗宋
\newCJKfontfamily\HT{FZHei-B01}
\newCJKfontfamily\dahei{Source Han Sans SC Medium} % 大黑
\newCJKfontfamily\cuhei{Source Han Sans SC Bold} % 粗黑
\newCJKfontfamily\FS{FZFangSong-Z02}
\newCJKfontfamily\ks{FZKai-Z03}
% --- 题目环境：保持与完美版一致的硬朗风格 ---
% 1. 定义一个新的 tcolorbox 环境，并开启自动计数
\newtcolorbox[auto counter]{mathproblem}[1]{
    sharp corners,
    colframe=black,
    colback=white,
    coltitle=white,
    colbacktitle=black,
    fonttitle=\bfseries\large,
    % 使用 \thetcbcounter 获取当前自动生成的题号
    title={题 \thetcbcounter \hfill \small 考点: #1},
    boxrule=1pt,
    titlerule=0pt,
    toptitle=1.5mm,
    bottomtitle=1.5mm,
    before skip=15pt,
    after skip=10pt
}

% --- 隐身术：定义“吞噬”内容的环境 ---

% 使用 \NewEnviron{name}{} 会捕捉环境内的所有内容并直接丢弃，不进行任何排版
\NewEnviron{method}{}
\NewEnviron{mathsolution}{}
\NewEnviron{pitfall}{}

% 如果你在文中使用了 \hrule 或额外的空白，也可以根据需要在这里重定义