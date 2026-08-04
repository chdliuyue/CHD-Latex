# CHD-Latex

## 长安大学博士学位论文 LaTeX 模板

[![LaTeX](https://img.shields.io/badge/LaTeX-Thesis%20Template-008080?logo=latex)](https://www.latex-project.org/)
[![Compiler](https://img.shields.io/badge/Compiler-XeLaTeX-2C6EBB)](https://tug.org/xetex/)
[![University](https://img.shields.io/badge/Chang'an%20University-Doctoral%20Thesis-8C1D40)](https://www.chd.edu.cn/)

CHD-Latex 是面向长安大学中文博士学位论文的 LaTeX 模板，提供封面、声明、中英文摘要、目录、图表清单、主要符号表、正文、参考文献、附录、研究成果、致谢和书脊等基本结构。

模板依据学校公开的 **《长安大学研究生学位论文撰写规范》** 开发：

> [查看学校规范 PDF（24 页）](https://xxgk.chd.edu.cn/_mediafile/zerui87/2014/10/20/2opzjtyy3y.pdf)

> [!IMPORTANT]
> 本项目是由个人维护的非官方模板，不代表长安大学研究生院或任何学院的官方发布。学校和学院的学位论文要求可能更新；正式送审、答辩或归档前，请以当年有效文件及学院通知为准。

## 模板特点

- 使用 **XeLaTeX** 编译，支持中文论文排版。
- 个人信息集中保存在 `config/metadata.tex`，正文文件不需要反复修改封面字段。
- 中英文封面、独创性声明和知识产权权属声明自动生成。
- 前置部分使用小写罗马数字，正文至致谢使用阿拉伯数字连续编号。
- 正文采用双面版式，自动生成奇偶页不同的页眉。
- 图、表和公式按章编号，并提供三线表、脚注和附录示例。
- 参考文献采用 GB/T 7714 数字顺序制和上标引用格式。
- 支持 Overleaf；缺少 Windows 字体时自动使用开源字体回退。
- 书脊由 `spine.tex` 单独生成，不会并入电子版论文。

## 快速开始

### 方法一：Overleaf

1. 下载本仓库 ZIP 文件并上传至 Overleaf，或在 Overleaf 中从 GitHub 导入本项目。
2. 打开项目设置，将编译器选择为 **XeLaTeX**。
3. 将主文档设置为 `main.tex`。
4. 修改 `config/metadata.tex` 中的论文信息。
5. 替换摘要、章节、研究成果和致谢中的示例内容。
6. 点击 **Recompile** 生成论文 PDF。

> Overleaf 通常不提供宋体、黑体和 Times New Roman。模板会自动回退到 Fandol 中文字体和 TeX Gyre Termes，以保证在线编译稳定。最终归档如要求严格核验指定字体，建议在安装了学校要求字体的本机环境中重新生成并检查终稿。

### 方法二：本地编译

首先安装包含 XeLaTeX、BibTeX、`ctex` 和 `gbt7714` 等宏包的 TeX 发行版，例如 TeX Live 或 MiKTeX。

```bash
git clone https://github.com/chdliuyue/CHD-Latex.git
cd CHD-Latex
latexmk main.tex
```

仓库中的 `latexmkrc` 已将 XeLaTeX 设置为默认编译引擎。若未安装 `latexmk`，可手动执行：

```bash
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

清理辅助文件：

```bash
latexmk -c
```

单独生成书脊：

```bash
xelatex spine.tex
```

生成的 `spine.pdf` 仅用于装订设计，不应与 `main.pdf` 合并后提交电子版论文。

## 文件结构

```text
CHD-Latex/
├── main.tex                         # 论文主入口与装订顺序
├── chduthesis.cls                   # 模板类：页面、字体、标题、页眉页脚等
├── latexmkrc                        # latexmk 的 XeLaTeX 编译配置
├── spine.tex                        # 独立书脊文件
├── config/
│   └── metadata.tex                 # 封面及论文元数据
├── frontmatter/
│   ├── abstract-cn.tex              # 中文摘要
│   ├── abstract-en.tex              # 英文摘要
│   └── symbols.tex                  # 主要符号表
├── chapters/
│   ├── chapter01.tex                # 正文章节及引用、脚注示例
│   ├── chapter02.tex                # 公式、插图和三线表示例
│   └── conclusion.tex               # 无章号结论
├── appendices/
│   └── appendix-a.tex               # 附录示例
├── backmatter/
│   ├── achievements.tex             # 攻读学位期间取得的研究成果
│   └── acknowledgements.tex         # 致谢
├── references/
│   └── references.bib               # BibTeX 文献数据库
└── images/
    ├── logo1.jpg                     # 校徽图像
    └── logo2.png                     # 校名字样
```

## 第一步：填写论文信息

打开 `config/metadata.tex`，修改以下字段：

| 命令 | 内容 |
|---|---|
| `\chdclassification{}` | 中国图书馆分类号 |
| `\chdstudentid{}` | 学号，不需要重复填写学校代码 10710 |
| `\chdtitlecn{}` | 中文论文题目 |
| `\chdtitleen{}` | 英文论文题目 |
| `\chdauthorcn{}` / `\chdauthoren{}` | 中英文作者姓名 |
| `\chdsupervisorcn{}` / `\chdsupervisoren{}` | 中英文导师信息 |
| `\chddegreecategory{}` | 申请学位类别，例如“工学博士” |
| `\chdmajor{}` | 学科专业名称 |
| `\chdsubmitdate{}` | 论文提交日期 |
| `\chddefensedate{}` | 论文答辩日期 |

例如：

```latex
\chdclassification{U491}
\chdstudentid{2023000000}
\chdtitlecn{论文中文题目}
\chdtitleen{English Dissertation Title}
\chdauthorcn{张\quad 三}
\chdauthoren{Zhang San}
\chdsupervisorcn{李\quad 教授}
\chdsupervisoren{Prof. Li}
\chddegreecategory{工学博士}
\chdmajor{交通运输工程}
\chdsubmitdate{2026 年 4 月 10 日}
\chddefensedate{2026 年 5 月 20 日}
```

请按学院最终要求核对姓名空格、导师职称、专业名称和日期写法。

## 第二步：组织论文内容

### 摘要与关键词

- 中文摘要：`frontmatter/abstract-cn.tex`
- 英文摘要：`frontmatter/abstract-en.tex`
- 中文关键词：`\chdkeywords{关键词一，关键词二，关键词三}`
- 英文关键词：`\chdkeywordsEN{keyword one, keyword two, keyword three}`

中英文摘要的研究目的、方法、主要结果、结论和关键词应保持一致。

### 正文章节

在 `chapters/` 中新建或修改章节文件，并在 `main.tex` 中按顺序加入：

```latex
\include{chapters/chapter01}
\include{chapters/chapter02}
\include{chapters/chapter03}
```

普通章节使用：

```latex
\chapter{章节题目}
\section{一级节题目}
\subsection{二级节题目}
```

结论按学校规范独立成章但不编章号，模板已在 `chapters/conclusion.tex` 中使用 `\chdchapterstar{结论}` 实现。

### 图、表、公式、脚注和引用

可直接参考以下示例文件：

- `chapters/chapter01.tex`：文献引用和页下注；
- `chapters/chapter02.tex`：按章编号的公式、插图和三线表；
- `appendices/appendix-a.tex`：附录及 A1、A2 等编号；
- `references/references.bib`：BibTeX 文献条目。

正文引用示例：

```latex
已有研究提出了相应方法\cite{gipps1981}。
多篇文献会自动排序和压缩\cite{gipps1981,treiber2000,bishop2006}。
```

## 第三步：按需要增删模块

### 图表清单

论文中图表较少时，可在 `main.tex` 中注释：

```latex
% \chdlistoffigures
% \chdlistoftables
```

### 主要符号表

不需要主要符号表时，注释：

```latex
% \include{frontmatter/symbols}
```

### 附录

没有附录时，同时注释：

```latex
% \chdappendices
% \include{appendices/appendix-a}
```

## 已实现的主要格式

| 项目 | 模板实现 |
|---|---|
| 纸张与页边距 | A4；上、下、左、右分别为 25、25、30、20 mm |
| 正文 | 小四号宋体，1.5 倍行距，段前段后 0，首行缩进 2 字符 |
| 章、节、条标题 | 三号、四号、小四号黑体；标题单倍行距；段前段后各 0.5 行 |
| 页码 | 摘要至符号表使用小写罗马数字；第一章至致谢使用阿拉伯数字 |
| 页眉 | 奇数页显示章号与章题；偶数页显示“长安大学博士学位论文” |
| 图、表和公式 | 按章编号；图题置下，表题置上；提供三线表样式 |
| 参考文献 | GB/T 7714 数字顺序制；正文采用排序压缩的上标序号 |
| 附录 | 图、表和公式采用 A1、A2 等编号 |
| 页面起始 | 每章另起一页，但不强制从奇数页开始，文档类使用 `openany` |
| 正反面 | 封面与声明按单面材料处理；从中文摘要开始进入双面正文 |
| 目录范围 | 从第一章开始；结论、参考文献、附录、研究成果和致谢进入目录 |

完整要求请直接查阅[学校规范 PDF](https://xxgk.chd.edu.cn/_mediafile/zerui87/2014/10/20/2opzjtyy3y.pdf)。

## 提交前检查清单

以下内容无法仅靠 LaTeX 模板自动保证，需要作者人工检查：

- [ ] 已确认当年研究生院和所在学院的最新论文模板及提交要求。
- [ ] 所有示例文字、占位内容和示例参考文献均已删除或替换。
- [ ] 中文封面、英文封面、专业名称、导师信息和日期准确无误。
- [ ] 论文独创性声明和知识产权权属声明已按要求亲笔签名并填写日期。
- [ ] 中英文摘要内容一致，关键词对应。
- [ ] 中文摘要、论文篇幅和参考文献构成满足当前有效要求。
- [ ] 所有图、表、公式在正文中均有引用，编号连续，图题和表题准确。
- [ ] 图中文字、坐标、符号和计量单位清晰且与正文一致。
- [ ] 文献条目信息完整，正文引用与文后参考文献一一对应。
- [ ] 图表清单、符号表和附录已按论文实际内容保留或删除。
- [ ] 本地终稿字体、页边距、分页、页眉页脚和空白页已经逐页检查。
- [ ] 书脊文件未误并入电子版论文 PDF。

所链接规范中给出的博士论文内容性参考包括：中文摘要一般为 800--1200 字，关键词一般为 3--8 个，论文一般不少于 6 万字；博士论文参考文献一般不少于 80 篇，其中期刊文献不少于 80%，国外文献不少于 20 篇，并以近 5 年文献为主。由于这些要求可能调整，请勿将上述数字替代当年正式通知。

## 字体说明

模板按以下顺序选择字体：

| 内容 | 优先字体 | Overleaf 或缺失时回退 |
|---|---|---|
| 中文正文 | 宋体（SimSun） | Fandol 中文字体 |
| 中文标题 | 黑体（SimHei） | Fandol 中文字体 |
| 封面中文 | 华文中宋（STZhongsong） | 黑体 |
| 英文、数字和拉丁字符 | Times New Roman | TeX Gyre Termes |

字体回退以稳定编译为目标，不等同于学校指定商业字体的逐字形复现。

## 常见问题

### 为什么必须选择 XeLaTeX？

`chduthesis.cls` 使用 `fontspec` 和 `xeCJK` 管理中英文字体，并会在其他编译引擎下主动报错。

### 为什么修改 BibTeX 后参考文献没有更新？

完整编译需要依次运行 XeLaTeX、BibTeX、XeLaTeX、XeLaTeX。使用 `latexmk main.tex` 或 Overleaf 自动编译可以完成这些步骤。

### 为什么目录、引用或图表编号显示异常？

交叉引用和目录通常需要多次编译。请执行 `latexmk main.tex`；若问题仍存在，可先执行 `latexmk -c` 清理辅助文件后重新编译。

### 为什么 Overleaf 与本地输出的字体略有不同？

两种环境可用字体不同。Overleaf 会使用模板定义的开源回退字体，本地安装宋体、黑体、华文中宋和 Times New Roman 后会优先使用这些字体。

### 可以用于硕士学位论文吗？

当前模板类、封面、页眉和元数据按**博士学位论文**设计，并非硕士论文模板。直接用于硕士论文前，需要根据学校对应规范修改封面、页眉、学位类别和相关结构。

## 问题反馈与贡献

如果发现排版与学校最新要求不一致，欢迎提交 [Issue](https://github.com/chdliuyue/CHD-Latex/issues)，并尽量附上：

1. 学校或学院正式文件的链接、标题和发布日期；
2. 出现问题的最小 LaTeX 示例；
3. 使用的 TeX 发行版、编译器和日志；
4. 预期结果与实际结果的截图。

也欢迎通过 Pull Request 改进模板。涉及格式变更时，请说明依据，避免仅凭个人习惯修改全局样式。

## 许可证

本仓库目前未包含 `LICENSE` 文件。在明确添加开源许可证之前，项目的复制、修改和再发布权限尚未被正式授予。建议维护者根据预期使用方式补充合适的许可证，并单独确认校徽、校名字样等图像资产的使用边界。

## 致谢

感谢长安大学公开学位论文撰写规范，以及 LaTeX、CTeX、`gbt7714` 等开源项目提供的排版基础。

---

如果这个模板对你的博士论文写作有帮助，欢迎 Star 本仓库。正式提交前，请再次核对学校及学院当年的最新要求。
