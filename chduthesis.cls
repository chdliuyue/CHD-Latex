\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{chduthesis}[2026/08/03 v1.1 Chang'an University doctoral thesis]

\LoadClass[UTF8,zihao=-4,twoside,openany]{ctexbook}

\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{chduthesis}{This template requires XeLaTeX}{Select XeLaTeX as the Overleaf compiler.}
\fi

\RequirePackage[
  a4paper,
  top=25mm,
  bottom=25mm,
  left=30mm,
  right=20mm,
  asymmetric,
  headheight=5mm,
  headsep=5mm,
  footskip=10mm
]{geometry}
\RequirePackage{fontspec}
\RequirePackage{xeCJK}
\RequirePackage{setspace}
\RequirePackage{fancyhdr}
\RequirePackage{emptypage}
\RequirePackage{etoolbox}
\RequirePackage{chngcntr}
\RequirePackage{enumitem}
\RequirePackage{amsmath,amssymb,bm}
\RequirePackage{graphicx}
\RequirePackage{booktabs,longtable,tabularx,multirow,makecell,threeparttable}
\RequirePackage{caption,subcaption}
\RequirePackage{titletoc}
\RequirePackage{url}
\RequirePackage[sort&compress]{gbt7714}
\RequirePackage[hidelinks,unicode,bookmarksnumbered=true]{hyperref}
\RequirePackage{bookmark}

% Times New Roman 在 Overleaf 通常不可用，自动回退到度量兼容的 TeX Gyre Termes。
\IfFontExistsTF{Times New Roman}
  {\setmainfont{Times New Roman}}
  {\setmainfont{texgyretermes-regular.otf}[
    BoldFont=texgyretermes-bold.otf,
    ItalicFont=texgyretermes-italic.otf,
    BoldItalicFont=texgyretermes-bolditalic.otf
  ]}

% 本机存在学校规范字体时优先使用；Overleaf 由 ctex/Fandol 安全回退。
\IfFontExistsTF{SimSun}{%
  \setCJKmainfont{SimSun}[AutoFakeBold=3]
  \setCJKfamilyfont{zhsong}{SimSun}[AutoFakeBold=3]
}{}
\IfFontExistsTF{SimHei}{%
  \setCJKsansfont{SimHei}[AutoFakeBold=3]
  \setCJKfamilyfont{zhhei}{SimHei}[AutoFakeBold=3]
}{}
\IfFontExistsTF{STZhongsong}
  {\newCJKfontfamily\chdcoverfont{STZhongsong}[AutoFakeBold=2]}
  {\newcommand{\chdcoverfont}{\heiti}}

\graphicspath{{images/}}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
\setstretch{1.5}
\raggedbottom
\AtBeginDocument{\setstretch{1.5}\songti\zihao{-4}}
\AtBeginDocument{%
  \hyphenpenalty=10000
  \exhyphenpenalty=10000
  \emergencystretch=2em
}

% 章、节、条标题：三号/四号/小四号黑体，单倍行距，段前后各 0.5 行。
\ctexset{
  chapter={
    name={第,章},
    number=\chinese{chapter},
    aftername=\quad,
    format=\centering\singlespacing\heiti\zihao{3}\bfseries,
    beforeskip=0.5\baselineskip,
    afterskip=0.5\baselineskip,
    afterindent=true,
    fixskip=true
  },
  section={
    format=\raggedright\singlespacing\heiti\zihao{4}\bfseries,
    beforeskip=0.5\baselineskip,
    afterskip=0.5\baselineskip,
    afterindent=true,
    fixskip=true
  },
  subsection={
    format=\raggedright\singlespacing\heiti\zihao{-4}\bfseries,
    beforeskip=0.5\baselineskip,
    afterskip=0.5\baselineskip,
    afterindent=true,
    fixskip=true
  },
  subsubsection={
    format=\raggedright\singlespacing\heiti\zihao{-4}\bfseries,
    beforeskip=0.5\baselineskip,
    afterskip=0.5\baselineskip,
    afterindent=true,
    fixskip=true
  },
  contentsname={目\qquad 录},
  listfigurename={图\qquad 清\qquad 单},
  listtablename={表\qquad 清\qquad 单}
}

% 页面样式：前置部分仅有页码；正文奇数页为章题，偶数页为校名与学位类别。
\fancypagestyle{chdfront}{
  \fancyhf{}
  \fancyfoot[C]{\songti\zihao{5}\thepage}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}
\fancypagestyle{chdmain}{
  \fancyhf{}
  \fancyhead[CO]{\songti\zihao{5}\nouppercase{\leftmark}}
  \fancyhead[CE]{\songti\zihao{5}长安大学博士学位论文}
  \fancyfoot[C]{\songti\zihao{5}\thepage}
  \renewcommand{\headrulewidth}{0.7pt}
  \renewcommand{\footrulewidth}{0pt}
}
\fancypagestyle{plain}{
  \fancyhf{}
  \fancyhead[CO]{\songti\zihao{5}\nouppercase{\leftmark}}
  \fancyhead[CE]{\songti\zihao{5}长安大学博士学位论文}
  \fancyfoot[C]{\songti\zihao{5}\thepage}
  \renewcommand{\headrulewidth}{0.7pt}
  \renewcommand{\footrulewidth}{0pt}
}
\renewcommand{\chaptermark}[1]{\markboth{第\chinese{chapter}章\quad #1}{}}

% 图、表和公式均按章编号；题注为五号加粗并居中。
\renewcommand{\thefigure}{\arabic{chapter}.\arabic{figure}}
\renewcommand{\thetable}{\arabic{chapter}.\arabic{table}}
\renewcommand{\theequation}{\arabic{chapter}.\arabic{equation}}
\DeclareCaptionFont{chdcaption}{\songti\zihao{5}\bfseries\linespread{1}\selectfont}
\captionsetup{font=chdcaption,labelsep=quad,justification=centering,singlelinecheck=true}
% 题注与图表内容之间统一为固定 6pt，避免因正文、题注字号及行距不同而产生尺度漂移。
\captionsetup[figure]{position=bottom,skip=6pt,belowskip=0pt}
\captionsetup[table]{position=top,skip=6pt,belowskip=0pt}
% 文中浮动体采用较紧间距；页顶、页底浮动体适当加宽，以补偿其后标题段前距的合并。
\setlength{\intextsep}{6pt plus 1pt minus 1pt}
\setlength{\textfloatsep}{10pt plus 1pt minus 2pt}
\setlength{\floatsep}{10pt plus 1pt minus 1pt}
\renewcommand{\arraystretch}{1.3}
\setlength{\tabcolsep}{0.5em}
\setlength{\heavyrulewidth}{1.5pt}
\setlength{\lightrulewidth}{1pt}
\setlength{\cmidrulewidth}{1pt}
\AtBeginEnvironment{table}{\singlespacing\zihao{5}}
\AtBeginEnvironment{longtable}{\singlespacing\zihao{5}}
\newcommand{\chdtablenote}[1]{\par\noindent\songti\zihao{5}附注：#1\par}

% 页下注：小五号宋体，分隔线为版心宽度的四分之一。
\counterwithout{footnote}{chapter}
\renewcommand{\footnotesize}{\setstretch{1.2}\songti\zihao{-5}}
\renewcommand{\footnoterule}{%
  \kern-3pt
  \hrule width .25\textwidth height .4pt
  \kern 2.6pt
}

% 目录层级依据附件 10 的坐标设置：章、节编号同列，条编号再缩进约 1 个汉字。
% 左缩进与编号盒宽分别控制“编号起点”和“题名起点”，避免章号倒挂到版心外。
\titlecontents{chapter}[24mm]
  {\addvspace{0.5\baselineskip}\setstretch{1.5}\heiti\zihao{-4}\bfseries}
  {\contentslabel{15mm}}{\hspace*{-15mm}}
  {\titlerule*[0.6pc]{.}\contentspage}
\titlecontents{section}[17.6mm]
  {\setstretch{1.5}\songti\zihao{-4}}
  {\contentslabel{8.5mm}}{\hspace*{-8.5mm}}
  {\titlerule*[0.6pc]{.}\contentspage}
\titlecontents{subsection}[24mm]
  {\setstretch{1.5}\songti\zihao{-4}}
  {\contentslabel{11.1mm}}{\hspace*{-11.1mm}}
  {\titlerule*[0.6pc]{.}\contentspage}

% 参考文献：数字顺序制、排序压缩、上标标注。
\bibliographystyle{references/chdu-numerical}
\citestyle{super}
\setlength{\bibsep}{0pt}
\AtBeginEnvironment{thebibliography}{\onehalfspacing\songti\zihao{-4}}

% 可编辑的论文元数据。
\makeatletter
\def\chd@classification{}
\def\chd@studentid{}
\def\chd@titlecn{}
\def\chd@titleen{}
\def\chd@authorcn{}
\def\chd@authoren{}
\def\chd@supervisorcn{}
\def\chd@supervisoren{}
\def\chd@degreecategory{}
\def\chd@major{}
\def\chd@submitdate{}
\def\chd@defensedate{}
\def\chd@university{长安大学}
\def\chd@universityen{Chang'an University, Xi'an, China}

\newcommand{\chdclassification}[1]{\gdef\chd@classification{#1}}
\newcommand{\chdstudentid}[1]{\gdef\chd@studentid{#1}}
\newcommand{\chdtitlecn}[1]{\gdef\chd@titlecn{#1}}
\newcommand{\chdtitleen}[1]{\gdef\chd@titleen{#1}}
\newcommand{\chdauthorcn}[1]{\gdef\chd@authorcn{#1}}
\newcommand{\chdauthoren}[1]{\gdef\chd@authoren{#1}}
\newcommand{\chdsupervisorcn}[1]{\gdef\chd@supervisorcn{#1}}
\newcommand{\chdsupervisoren}[1]{\gdef\chd@supervisoren{#1}}
\newcommand{\chddegreecategory}[1]{\gdef\chd@degreecategory{#1}}
\newcommand{\chdmajor}[1]{\gdef\chd@major{#1}}
\newcommand{\chdsubmitdate}[1]{\gdef\chd@submitdate{#1}}
\newcommand{\chddefensedate}[1]{\gdef\chd@defensedate{#1}}

% 中文、英文封面。
\newcommand{\makechdcover}{%
  \begin{titlepage}
    \thispagestyle{empty}
    \vspace*{-8.4mm}
    \noindent
    \begin{minipage}[t]{0.55\textwidth}
      \vspace*{-4.9mm}
      \leftskip=1.8mm
      \singlespacing\songti\zihao{4}
      分类号: \chd@classification\par
      \vspace*{4.7mm}
      10710-\chd@studentid
    \end{minipage}%
    \begin{minipage}[t]{0.45\textwidth}
      \vspace{0pt}
      \raggedleft
      \IfFileExists{images/logo1.jpg}{\includegraphics[height=18mm]{images/logo1.jpg}\hspace*{11mm}}{\fbox{校徽}}
    \end{minipage}

    \vspace*{9mm}
    \begin{center}
      \hspace*{-10mm}\IfFileExists{images/logo2.png}{\includegraphics[width=54mm]{images/logo2.png}}{\chdcoverfont\zihao{1}长安大学}

      \vspace*{-3.4mm}
      {\hspace*{-10mm}\chdcoverfont\fontsize{42pt}{50pt}\selectfont\bfseries
       博\hspace{0.35em}士\hspace{0.35em}学\hspace{0.35em}位\hspace{0.35em}论\hspace{0.35em}文\par}

      \vspace*{12mm}
      {\hspace*{-10mm}\singlespacing\songti\zihao{2}\bfseries\chd@titlecn\par}

      \vspace*{2mm}
      {\hspace*{-10mm}\songti\zihao{3}\chd@authorcn\par}
    \end{center}

    \vspace*{-1mm}
    \begin{center}
      \singlespacing\songti\zihao{4}
      \renewcommand{\arraystretch}{1.8}
      \setlength{\tabcolsep}{0.55em}
      \hspace*{-10mm}\begin{tabular}{l c l c}
        导师姓名职称 & \multicolumn{3}{c}{\makebox[100mm][c]{\chd@supervisorcn}} \\ \cline{2-4}
        申请学位类别 & \makebox[32mm][c]{\chd@degreecategory} & 学科专业名称 & \makebox[45mm][c]{\chd@major} \\ \cline{2-2}\cline{4-4}
        论文提交日期 & \makebox[32mm][c]{\chd@submitdate} & 论文答辩日期 & \makebox[45mm][c]{\chd@defensedate} \\ \cline{2-2}\cline{4-4}
        学位授予单位 & \multicolumn{3}{c}{\makebox[100mm][c]{\chd@university}} \\ \cline{2-4}
      \end{tabular}
    \end{center}
    \vspace*{8mm}
  \end{titlepage}

  \begin{titlepage}
    \thispagestyle{empty}
    \begin{center}
      \vspace*{27mm}
      {\singlespacing\rmfamily\zihao{-2}\bfseries\chd@titleen\par}
      \vspace*{14mm}
      {\singlespacing\rmfamily\zihao{4} A Dissertation Submitted for the Degree of Doctor\par}
      \vspace*{18mm}
      {\singlespacing\rmfamily\zihao{-3}\bfseries
        \renewcommand{\arraystretch}{3.3}
        \begin{tabular}{ll}
          Candidate: & \chd@authoren \\
          Supervisor: & \chd@supervisoren
        \end{tabular}\par}
      \vspace*{27mm}
      {\singlespacing\rmfamily\zihao{-3}\chd@universityen\par}
      \vspace*{30mm}
    \end{center}
  \end{titlepage}
}

% 独创性声明和知识产权权属声明，严格按规范附件 7 排列在同一页。
\newcommand{\makechddeclarations}{%
  \thispagestyle{empty}
  \null
  \clearpage
  \thispagestyle{empty}
  \noindent\hspace*{1.76mm}\begin{minipage}[t]{146.5mm}
  \vspace*{-6mm}
  \setstretch{1.5}\songti\zihao{-4}
  \setlength{\baselineskip}{23.4pt}
  \setlength{\parindent}{2em}
  \begin{center}\singlespacing\chdcoverfont\zihao{-2}\bfseries 论文独创性声明\end{center}
  \vspace*{-0.1\baselineskip}
  \noindent\hspace*{2em}本人声明：本人所呈交的学位论文是在导师的指导下，独立进行研究工作所取得的成果。除论文中已经注明引用的内容外，对论文的研究做出重要贡献的个人和集体，均已在文中以明确方式标明。本论文中不包含任何未加明确注明的其他个人或集体已经公开发表的成果。

  本声明的法律责任由本人承担。

  \vspace*{0.97\baselineskip}
  \noindent\hspace*{4.5em}\makebox[80.45mm][l]{论文作者签名：}年\qquad 月\qquad 日

  \vspace*{1.7\baselineskip}
  \begin{center}\singlespacing\chdcoverfont\zihao{-4}\bfseries 论文知识产权权属声明\end{center}
  \vspace*{0pt}
  \noindent\hspace*{2em}本人在导师指导下所完成的论文及相关的职务作品，知识产权归属学校。学校享有以任何方式发表、复制、公开阅览、借阅以及申请专利等权利。本人离校后发表或使用学位论文或与该论文直接相关的学术论文或成果时，署名单位仍然为长安大学。

  \noindent（保密的论文在解密后应遵守此规定）

  \vspace*{2\baselineskip}
  \noindent\hspace*{4.5em}\makebox[80.45mm][l]{论文作者签名：}年\qquad 月\qquad 日

  \vspace*{0.67\baselineskip}
  \noindent\hspace*{4.5em}\makebox[80.45mm][l]{导\ 师\ 签\ 名：}年\qquad 月\qquad 日
  \end{minipage}
  \clearpage
}
\makeatother

% 前置部分、主体部分及无编号章节命令。
\newcommand{\chdfrontmatter}{%
  \clearpage
  \frontmatter
  \hypersetup{pageanchor=true}
  \pagenumbering{roman}
  \setcounter{page}{1}
  \pagestyle{chdfront}
  \setstretch{1.5}
}
\newcommand{\chdmainmatter}{%
  \clearpage
  \mainmatter
  \pagestyle{chdmain}
  \setstretch{1.5}
}
\newcommand{\chdchapterstar}[1]{%
  \chapter*{#1}
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}
  \markboth{#1}{#1}
  \thispagestyle{plain}
}
\newcommand{\chdchapterstarentry}[2]{%
  \chapter*{#1}
  \phantomsection
  \addcontentsline{toc}{chapter}{#2}
  \markboth{#2}{#2}
  \thispagestyle{plain}
}
\newcommand{\chdfrontchapter}[2]{%
  \chapter*{#1}
  \phantomsection
  \markboth{#2}{#2}
  \thispagestyle{chdfront}
}
\newcommand{\chdtableofcontents}{%
  \clearpage
  \begingroup
    \ctexset{chapter={format=\centering\singlespacing\heiti\zihao{-2}\bfseries}}
    \tableofcontents
  \endgroup
  \thispagestyle{chdfront}
}
\newcommand{\chdlistoffigures}{%
  \clearpage
  \begingroup
    \ctexset{chapter={format=\centering\singlespacing\heiti\zihao{3}\bfseries}}
    \listoffigures
  \endgroup
  \thispagestyle{chdfront}
}
\newcommand{\chdlistoftables}{%
  \clearpage
  \begingroup
    \ctexset{chapter={format=\centering\singlespacing\heiti\zihao{3}\bfseries}}
    \listoftables
  \endgroup
  \thispagestyle{chdfront}
}
% 中英文摘要正文共用同一局部环境，明确采用字面 1.5 倍行距与 2em 首行缩进。
\newenvironment{chdabstractbody}{%
  \par\begingroup
  \setstretch{1.5}%
  \setlength{\baselineskip}{23.4pt}%
  \setlength{\parindent}{2em}%
  \setlength{\parskip}{0pt}%
}{%
  \par\endgroup
}
\newcommand{\chdkeywords}[1]{%
  \par{\setstretch{1.5}\setlength{\parindent}{2em}%
  \heiti\zihao{-4}\bfseries\setlength{\baselineskip}{23.4pt}\indent
  关键词：\songti\mdseries #1\par}%
}
\newcommand{\chdkeywordsEN}[1]{%
  \par{\setstretch{1.5}\setlength{\parindent}{2em}%
  \rmfamily\zihao{-4}\bfseries\setlength{\baselineskip}{23.4pt}\indent
  Key words: \mdseries #1\par}%
}
\newcommand{\chdbibliography}[1]{%
  \cleardoublepage
  \phantomsection
  \addcontentsline{toc}{chapter}{参考文献}
  \markboth{参考文献}{参考文献}
  \bibliography{#1}
}

% 附录编号采用 A1、A2……，与正文的 1.1、1.2……区分。
\newcommand{\chdappendices}{%
  \appendix
  \ctexset{chapter={name={附录,},number=\Alph{chapter},aftername=\quad}}
  \renewcommand{\chaptermark}[1]{\markboth{附录\Alph{chapter}\quad ##1}{}}
  \renewcommand{\thefigure}{\Alph{chapter}\arabic{figure}}
  \renewcommand{\thetable}{\Alph{chapter}\arabic{table}}
  \renewcommand{\theequation}{\Alph{chapter}\arabic{equation}}
}

\endinput
