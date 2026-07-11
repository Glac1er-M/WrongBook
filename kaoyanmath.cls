\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{kaoyanmath}[2026/03/14 Kaoyan Math - Perfect Version]

% 基础设置
\LoadClass[fontset=none, a4paper, oneside]{ctexbook}

% 必要宏包
\RequirePackage{geometry}
\RequirePackage{amsmath, amssymb, amsthm, bm}
\RequirePackage[most]{tcolorbox}
\RequirePackage{enumitem}
\RequirePackage{xcolor}
\RequirePackage{fontawesome5}
\RequirePackage{xeCJK}
\RequirePackage{tikz}
\RequirePackage{pgfplots}
\RequirePackage[colorlinks=true, linkcolor=black!90, anchorcolor=blue]{hyperref}
\geometry{left=2cm, right=2cm, top=2.5cm, bottom=2.5cm}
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

% 颜色定义
\definecolor{DeepGray}{RGB}{80, 80, 80} 

% --- 核心环境定义 ---

% 1. 题目环境：黑底白字标题，无圆角，纯黑白风格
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

% 2. 错误分析环境：深灰色、有圆角
\newtcolorbox{pitfall}{
    arc=3mm,                      % 明显的圆角
    colback=gray!10,              % 极浅灰背景
    colframe=DeepGray,            % 深灰边框
    boxrule=1.2pt,
    fonttitle=\bfseries\small,
    title={\faExclamationTriangle\ 错误分析},
    coltitle=white,
    left=8pt, right=8pt,
    before skip=10pt,
    after skip=10pt
}

% 3. 解题思路与标准答案
\newenvironment{method}{
    \vspace{5pt}
    \noindent\textbf{\framebox{思路}}
    \itshape
}{\vspace{7pt}}

\newenvironment{mathsolution}{
    \vspace{5pt}
    \noindent
    \colorbox{black!85}{\textcolor{white}{\textbf{答案}}}
    \normalfont
}{\vspace{10pt}\hrule\vspace{10pt}}