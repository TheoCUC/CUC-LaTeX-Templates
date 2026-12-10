\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{CUCThesis}[isaac]

% 论文参数设置
\RequirePackage{pgfkeys}
\RequirePackage{etoolbox}
\newcommand{\CUCThesis@TitleinBodyEN}{}
\newcommand{\CUCThesis@ApplicantUnit}{}
\newif\ifCUCThesisUsesAI
\pgfkeys{
  % 论文类别
  Type/.store in = \CUCThesis@Type,
  % 页眉
  Header/.store in = \CUCThesis@Header,
  % 分类号
  Classification/.store in = \CUCThesis@Classification,
  % 密级
  Security/.store in = \CUCThesis@Security,
  % 学号或同等学力申请号
  StudentID/.store in = \CUCThesis@StudentID,
  % 同等学力申请人单位
  ApplicantUnit/.store in = \CUCThesis@ApplicantUnit,
  % 中文论文题目（封面）
  TitleinCover/.store in = \CUCThesis@TitleinCover,
  % 英文论文题目（封面）
  TitleinCoverEN/.store in = \CUCThesis@TitleinCoverEN,
  % 中文论文题目（正文）
  TitleinBody/.store in = \CUCThesis@TitleinBody,
  % 英文论文题目（正文）
  TitleinBodyEN/.store in = \CUCThesis@TitleinBodyEN,
  % 申请人姓名
  Author/.store in = \CUCThesis@Author,
  % 指导教师
  Supervisor/.store in = \CUCThesis@Supervisor,
  % 专业名称
  Major/.store in = \CUCThesis@Major,
  % 研究方向
  Research/.store in = \CUCThesis@Research,
  % 所在学院
  College/.store in = \CUCThesis@College,
  % 提交日期
  Date/.store in = \CUCThesis@Date,
  % 中文关键词
  Keywords/.store in = \CUCThesis@Keywords,
  % 英文关键词
  KeywordsEN/.store in = \CUCThesis@KeywordsEN,
  % 按实际情况选用附件 3.1 中的声明。
  AIUsage/.is choice,
  AIUsage/used/.code = \CUCThesisUsesAItrue,
  AIUsage/unused/.code = \CUCThesisUsesAIfalse,
}
\newcommand{\setup}[1]{\pgfkeys{#1}}

% =============================== 论文版面设置 ===============================

% A4 双面排版，各章另起页。
\LoadClass[a4paper, zihao=-4, twoside, openany, fontset=fandol]{ctexbook}

% 设置英文字体为 Times New Roman
\RequirePackage{fontspec}
\setmainfont{Times New Roman}

% 正文和宋体加粗字段使用模板附带的宋体。
\IfFileExists{SIMSUN.TTC}{
    \setCJKmainfont{SIMSUN.TTC}[AutoFakeBold]
    \setCJKfamilyfont{zhsong}{SIMSUN.TTC}[AutoFakeBold]
}{}

% 优先使用本地黑体文件或系统黑体，缺省使用 CTeX 的 Fandol 黑体。
\IfFileExists{SimHei.ttf}{
    \setCJKfamilyfont{zhhei}{SimHei.ttf}[AutoFakeBold]
}{
    \IfFontExistsTF{Heiti SC Medium}{
        \setCJKfamilyfont{zhhei}{Heiti SC Medium}[BoldFont={Heiti SC Medium}]
    }{
        \IfFontExistsTF{SimHei}{\setCJKfamilyfont{zhhei}{SimHei}[AutoFakeBold]}{}
    }
}

% 调整页边距为：左右边距为2.5CM，上下边距为3.5CM
\RequirePackage[left=2.5cm,right=2.5cm,top=3.5cm,bottom=3.5cm,headheight=15pt]{geometry}

% 页码页眉设置
\RequirePackage{fancyhdr}
\fancypagestyle{thesis}{
    \fancyhf{}
    % 以已经输出的页数判断物理左右页，兼顾前置部分重新编号的情况。
    \fancyhead[L]{\ifodd\ReadonlyShipoutCounter\zihao{-5}\songti\CUCThesis@Header\fi}
    \fancyhead[R]{\ifodd\ReadonlyShipoutCounter\else\zihao{-5}\songti\nouppercase{\leftmark}\fi}
    \renewcommand{\headrulewidth}{0.4pt}
    \fancyfoot[C]{\zihao{-5}\songti\thepage}
}
\ctexset{chapter/pagestyle = thesis}
\pagestyle{thesis}
\renewcommand{\chaptermark}[1]{\markboth{#1}{}}

\fancypagestyle{nofoot}[thesis]{
    \fancyfoot{}
}

% 保留物理页，恢复编号和计数。进入和退出时先输出当前页。
\newenvironment{unnumberedpages}{%
    \clearpage
    \edef\CUCThesis@savedpage{\number\value{page}}%
    \let\CUCThesis@savedthepage\thepage
    \pagenumbering{gobble}%
    \hypersetup{pageanchor=false}%
}{%
    \clearpage
    \global\let\thepage\CUCThesis@savedthepage
    \setcounter{page}{\CUCThesis@savedpage}%
}

% 调整章节编号格式：章大标题为chapter, 格式为三号黑体，阿拉伯数字编号，顶格，编号与标题之间空1个字的间隙, （“章”标题下空小四号字一行）
\ctexset{
    chapter = {
        format = \raggedright \zihao{3} \bfseries \heiti,
        name = {},
        number = \arabic{chapter},
        aftername = \hspace{1em},
        beforeskip = 0pt,
        afterskip = 27bp
    },
    section = {
        format = \raggedright \zihao{-3} \bfseries \heiti,
        number = \thechapter.\arabic{section},
        aftername = \hspace{1em},
        beforeskip = 24bp,
        afterskip = 6bp
    },
    subsection = {
        format = \raggedright \zihao{4} \bfseries \heiti,
        number = \thesection.\arabic{subsection},
        aftername = \hspace{1em},
        beforeskip = 12bp,
        afterskip = 6bp
    },
    subsubsection = {
        format = \raggedright \zihao{-4} \bfseries \heiti,
        number = \thesubsection.\arabic{subsubsection},
        aftername = \hspace{1em},
        beforeskip = 12bp,
        afterskip = 6bp
    }
}

% 调整行间距
\RequirePackage{setspace}
\renewcommand{\baselinestretch}{1.35}

\newcommand{\startthesisbody}{%
    \clearpage
    % 出页数为奇数时补一张空白左页，从右页开始正文。
    \ifodd\ReadonlyShipoutCounter
        \thispagestyle{empty}%
        \null\newpage
    \fi
    \pagenumbering{arabic}%
    % CTeX 小四的单倍基线为 14.4 磅。
    \setstretch{\fpeval{22/14.4}}%
}

% 说明性脚注按页重新编号，文中使用带圆括号的上标。
\RequirePackage{perpage}
\counterwithout*{footnote}{chapter}
\MakePerPage{footnote}
\renewcommand{\thefootnote}{(\arabic{footnote})}

% 插图
\RequirePackage{graphicx}
\RequirePackage{booktabs}
% 插图、公式、表格编号样式
\RequirePackage{caption}
\DeclareCaptionLabelSeparator{cucspace}{\hspace{1em}}
\captionsetup{labelformat=default,labelsep=cucspace,justification=centering,skip=5pt}

% 数学公式宏包
\RequirePackage{amsmath}


\RequirePackage{titlesec}
\titlespacing{\section}{0pt}{17pt}{16.5pt}
\titlespacing{\subsection}{0pt}{13pt}{13pt}
\titlespacing{\subsubsection}{0pt}{13pt}{13pt}

% 列举
\RequirePackage{enumitem}

% 目录
\RequirePackage{tocloft}
\setcounter{tocdepth}{3}
\tocloftpagestyle{thesis}

\renewcommand{\contentsname}{目 \quad 录}
\renewcommand{\cfttoctitlefont}{\hfill\heiti\zihao{3}\bfseries}
\renewcommand{\cftaftertoctitle}{\hfill}
\renewcommand{\cftchapleader}{\zihao{4}\cftdotfill{0.6}}
\renewcommand{\cftsecleader}{\cftdotfill{0.6}}
\renewcommand{\cftsubsecleader}{\cftdotfill{0.6}}
\renewcommand{\cftsubsubsecleader}{\cftdotfill{0.6}}



% 按附件 5 每级目录条目缩进一个汉字。
\cftsetindents{chapter}{0em}{0em}
\cftsetindents{section}{1em}{0em}
\cftsetindents{subsection}{2em}{0em}
\cftsetindents{subsubsection}{3em}{0em}

% 设置字体
\renewcommand{\cftchapfont}{\bfseries\heiti\zihao{4}}
\renewcommand{\cftchappagefont}{\zihao{4}}
\renewcommand{\cftsecfont}{\bfseries\heiti\zihao{-4}}
\renewcommand{\cftsubsecfont}{\songti\zihao{-4}}
\renewcommand{\cftsubsubsecfont}{\songti\zihao{-4}}

\setlength{\cftbeforetoctitleskip}{0pt}
\setlength{\cftbeforesecskip}{2pt}

\newcommand{\thesistableofcontents}{%
  \begin{unnumberedpages}
    \pagestyle{nofoot}%
    \tocloftpagestyle{nofoot}%
    \setlength{\cftaftertoctitleskip}{\dimexpr2\baselineskip-\cftbeforechapskip\relax}%
    \pdfbookmark[0]{目录}{cucthesis.contents}%
    \tableofcontents
  \end{unnumberedpages}%
}

% 清单没有条目时仍打开辅助文件，下一轮编译可读到之后新增的题注。
\ExplSyntaxOn
\cs_new_protected:Npn \CUCThesis@iflistentries #1#2#3
  {
    \file_get:nnNTF { \jobname.#1 } { } \l_tmpa_tl
      { \tl_if_in:NnTF \l_tmpa_tl { \contentsline } {#2} {#3} }
      {#3}
  }
\ExplSyntaxOff

\newcommand{\CUCThesis@printlist}[4]{%
  \CUCThesis@iflistentries{#1}{%
    \let\CUCThesis@listnumberline\numberline
    \renewcommand{\numberline}{#2~\CUCThesis@listnumberline}%
    \vspace*{-5em}%
    \phantomsection
    \markboth{#3}{}%
    \addcontentsline{toc}{chapter}{#3}%
    #4%
    \thispagestyle{thesis}%
    \let\numberline\CUCThesis@listnumberline
    \clearpage
  }{\@starttoc{#1}}%
}

\newcommand{\listoffiguresandtables}{%
  \begingroup
  \renewcommand{\listfigurename}{插图清单}%
  \renewcommand{\listtablename}{附表清单}%
  \renewcommand{\cftloftitlefont}{\hfill\heiti\zihao{3}\bfseries}%
  \renewcommand{\cftafterloftitle}{\hfill}%
  \renewcommand{\cftfigleader}{\cftdotfill{0.6}}%
  \renewcommand{\cfttableader}{\cftdotfill{0.6}}%
  \renewcommand{\cftlottitlefont}{\hfill\heiti\zihao{3}\bfseries}%
  \renewcommand{\cftafterlottitle}{\hfill}%
  \CUCThesis@printlist{lof}{图}{插图清单}{\listoffigures}%
  \CUCThesis@printlist{lot}{表}{附表清单}{\listoftables}%
  \endgroup
}


% 内容模板
% 封面
\newcommand{\dunderline}[3][-6pt]{{
  \setbox0=\hbox{#3}
  \ooalign{\copy0\cr\rule[\dimexpr#1-#2\relax]{\wd0}{#2}}
}}

\newcommand{\datebox}[2]{
    {\hspace{1.4cm}\songti\zihao{4}\bfseries #1~\dunderline{1pt}{\makebox[6cm][c]{#2}}}
}


\RequirePackage{xcolor}
\RequirePackage{tabularray}
\DefTblrTemplate{caption-sep}{cucthesis}{\hspace{1em}}
\DefTblrTemplate{conthead-text}{cucthesis}{（续）}
\SetTblrTemplate{caption-sep}{cucthesis}
\SetTblrTemplate{conthead-text}{cucthesis}
\SetTblrStyle{caption,capcont}{halign=c,hang=0pt}
\RequirePackage[normalem]{ulem}
\renewcommand\ULthickness{1pt} 
\RequirePackage{xparse}

\NewDocumentCommand{\customtitle}{m}{%
  \def\do##1{\uline{\hfill{##1}\hfill}\par}%
  \docsvlist{#1}%
}

\newcommand{\coverpage}{
  \begin{titlepage}
    \def\CUCThesis@coveridlabel{学\hspace{2em}号：}%
    \let\CUCThesis@coverunitrow\@empty
    \ifdefstring{\CUCThesis@Type}{同等学力申请硕士学位论文}{%
      \def\CUCThesis@coveridlabel{申请号：}%
      \def\CUCThesis@coverunitrow{申请人单位： & \uline{\hfill \CUCThesis@ApplicantUnit \hfill} \\}%
    }{}%

    \vspace*{-1cm}
  
    {
      \noindent\songti\zihao{4}\bfseries
      \begin{tblr}{
        rows = {8mm},
        colspec = {lX[3]lX[2]},
        width = \textwidth
      }
        分类号： & \uline{\hfill \CUCThesis@Classification \hfill} &
        单位代码： & \uline{\hfill 10033 \hfill} \\
        密\hspace{1em}级： & \uline{\hfill \CUCThesis@Security \hfill} &
        \CUCThesis@coveridlabel & \uline{\hfill \CUCThesis@StudentID \hfill} \\
      \end{tblr}\par
    }


    \vspace*{0.6cm}
    \vfill

    % 插入一张图
    \begin{figure}[htbp]
      \centering
      \includegraphics[width=0.48\textwidth]{coverimg/CUCText.png}
    \end{figure}

    \vspace*{-3mm}
    \centering\zihao{-1}\songti{ \CUCThesis@Type }
    
    \vspace{0.6cm}
    \vfill

    \begin{figure}[htbp]
      \centering
      \includegraphics[width=0.18\textwidth]{coverimg/CUCLogo.png}
    \end{figure}

    \vfill

    {
      \noindent\songti\zihao{3}\bfseries
      \begin{tblr}{colspec = {cX}}
        中文论文题目： & \CUCThesis@TitleinCover \\
        英文论文题目： & \CUCThesis@TitleinCoverEN \\
      \end{tblr}\par
    }
    
    \vspace{10mm}
    \vfill

    {
      \noindent\centering\songti\zihao{4}\bfseries
      \begin{tblr}[expand=\CUCThesis@coverunitrow]{
        colspec = {cX},
        width = 0.65\textwidth,
      }
        申请人姓名： & \uline{\hfill \CUCThesis@Author \hfill} \\
        指导教师： & \uline{\hfill \CUCThesis@Supervisor \hfill} \\
        专业名称： & \uline{\hfill \CUCThesis@Major \hfill} \\
        研究方向： & \uline{\hfill \CUCThesis@Research \hfill} \\
        所在学院： & \uline{\hfill \CUCThesis@College \hfill} \\
        \CUCThesis@coverunitrow
      \end{tblr}\par
    }

    \vspace{8mm}

    \centering
    \datebox{论文提交日期}{\CUCThesis@Date}
  \end{titlepage}
  
  \clearpage
}

\newcommand{\CUCThesis@declarationsignatures}{%
  \par\vspace{1.5\baselineskip}%
  \noindent
  \parbox[t]{.48\linewidth}{作者签名：\par\vspace{1.5em}签字日期：\hspace{3em}年\hspace{2em}月\hspace{2em}日}%
  \hfill
  \parbox[t]{.48\linewidth}{导师签名：\par\vspace{1.5em}签字日期：\hspace{3em}年\hspace{2em}月\hspace{2em}日}%
  \par
}

\newcommand{\CUCThesis@declarationschool}{\underline{{\zihao{4}\heiti\bfseries 中国传媒大学}}}

% 附件 2：独创性声明与版权使用授权书。
\newcommand\copyrightpage[1][]{%
  \clearpage
  \thispagestyle{empty}%
  \vspace*{\baselineskip}%
  \begin{center}
    \zihao{-2}\songti 中国传媒大学研究生学位论文独创性声明
  \end{center}
  \vspace{\baselineskip}%
  \noindent\hspace{2em}本学位论文作者声明所呈交的学位论文是本人在导师指导下进行的研究工作及取得的研究成果。除了文中特别加以标注和致谢的地方外，论文中不包含其他人已经发表或撰写过的研究成果，也不包含为获得\CUCThesis@declarationschool 或其他教育机构的学位或证书而使用过的材料。其他个人或组织对本研究所做的任何贡献，均已在论文中作了明确的说明并表示谢意。\par
  \CUCThesis@declarationsignatures
  \vspace{2\baselineskip}%
  \begin{center}
    \zihao{-2}\songti 学位论文版权使用授权书
  \end{center}
  \vspace{\baselineskip}%
  \noindent\hspace{2em}本学位论文作者完全了解\CUCThesis@declarationschool 有权保留并向国家有关部门或机构送交本论文的复印件和电子版，允许论文被查阅和借阅。论文作者授权\CUCThesis@declarationschool 可以将学位论文的全部或部分内容编入有关数据库进行检索和传播，可以采用影印、缩印、扫描或拷贝等复制手段保存、汇编学位论文。\par
  （保密的学位论文在解密后适用本授权书）\par
  \CUCThesis@declarationsignatures
  \clearpage
}

% 附件 3.1：只排印与 AIUsage 对应的一份声明。
\newcommand{\aiintegritypage}{%
  \clearpage
  \thispagestyle{empty}%
  \vspace*{0pt}%
  \begin{center}
    \zihao{-2}\heiti\bfseries 中国传媒大学\par
    研究生学位论文人工智能使用诚信声明
  \end{center}
  \ifCUCThesisUsesAI
    \begin{center}\zihao{3}\songti\bfseries 关于使用人工智能的诚信声明\end{center}
    \noindent\hspace{2em}本学位论文作者郑重承诺：关于人工智能使用情况的声明和陈述真实无误，已对使用此类技术的所有细节进行了全面且诚实的报告（详见附录中《关于人工智能使用的声明》）；对于人工智能辅助完成的内容，已进行严格审查和修改，参考文献中不含AI为作者的论文；作品中根据实际情况已添加了显式标识或隐式标识。本人深知学术诚信的重要性，如经查实存在违法违规使用人工智能的情况或未声明的使用行为，本人自愿承担由此导致的学术不端责任。\par
  \else
    \begin{center}\zihao{3}\songti\bfseries 关于未使用人工智能的诚信声明\end{center}
    \noindent\hspace{2em}本学位论文作者郑重承诺：本人在学位论文（设计）的撰写过程中，未使用任何人工智能辅助工具；所有内容均基于个人研究、文献阅读及实验数据，学位论文中不存在任何人工智能辅助生成的内容，参考文献中不含AI为作者的论文。本人深知学术诚信的重要性，如经查实存在违法违规使用人工智能的情况或未声明的使用行为，本人自愿承担由此导致的学术不端责任。\par
  \fi
  \CUCThesis@declarationsignatures
  \clearpage
}

% 附件 3.2：供使用人工智能的论文在附录中逐项报告。
\newenvironment{aiusereport}{%
  \chapter[关于人工智能使用的声明]{\CUCThesis@Author\ 关于人工智能使用的声明}%
}{%
  \par\vspace{\baselineskip}%
  \begin{flushright}
    研究生（本人签字）：\makebox[6em]{}\par
    年\quad 月\quad 日
  \end{flushright}
}

% 中文摘要
\newenvironment{cnabstract}[1][关键词]{
  \clearpage
  \phantomsection     % 超链接
  \markboth{摘 \quad 要}{}
  % 罗马数字页码
  \pagenumbering{Roman}
  \addcontentsline{toc}{chapter}{\texorpdfstring{摘 \quad 要}{摘要}}
  % 居中
  \setup{
  % 中文关键词
  Keywords = #1,
  }

  \begin{center}
    \heiti\zihao{3} \bfseries \CUCThesis@TitleinBody
    
    \vspace{1em}

    \heiti\zihao{-3} \bfseries 摘 \quad 要

    \vspace{1em}
  \end{center}

}{

  \vspace{1em}
  {\heiti\zihao{4} 关键词：}
  \CUCThesis@Keywords
  \clearpage
}

% 英文摘要
\newenvironment{enabstract}[1][Keywords]{
  \clearpage
  \phantomsection     % 超链接
  \markboth{ABSTRACT}{}
  \addcontentsline{toc}{chapter}{ABSTRACT}
  \setup{
  % 英文关键词
  KeywordsEN = #1,
  }

  \begin{center}
    {
      \zihao{3}\bfseries
      \setlength{\leftskip}{1.25em plus 1fil}
      \setlength{\rightskip}{\leftskip}
      \MakeUppercase{\CUCThesis@TitleinBodyEN}\par
    }
    
    \vspace{3\baselineskip}

    {\zihao{4}\bfseries ABSTRACT\par}

    \vspace{2\baselineskip}
  \end{center}
  \setlength{\parindent}{1em}

}{
  \par\vspace{2\baselineskip}

  \noindent
  {\zihao{4} \bfseries KEYWORDS:}
  \MakeLowercase{\CUCThesis@KeywordsEN}
  \clearpage
}


% 参考文献
\RequirePackage[backend=biber,hyperref=true,sorting=none,style=gb7714-2015,url=true,gbtype=true]{biblatex}
\ExecuteBibliographyOptions{
  gbnamefmt = lowercase,
  gbpub     = false,
  gbalign   = left,
}

% 引文脚注用全文的方括号编号，不占用按页重编的说明性脚注编号。
\newcommand{\CUCThesis@citationfootnote}[1]{%
  \begingroup
  \let\@makefnmark\@empty
  \begin{NoHyper}\footnotetext{#1}\end{NoHyper}%
  \endgroup
}
\DeclareCiteCommand{\CUCThesis@citesources}[\CUCThesis@citationfootnote]
  {\boolfalse{citetracker}\boolfalse{pagetracker}\usebibmacro{prenote}}
  {\mkbibbrackets{\printfield{labelprefix}\printfield{labelnumber}}\space
   \usedriver{\DeclareNameAlias{sortname}{default}}{\thefield{entrytype}}}
  {\addperiod\space}
  {\usebibmacro{postnote}}

\NewDocumentCommand{\thesiscite}{O{} o m}{%
  \IfValueTF{#2}{%
    \cite[#1][#2]{#3}\CUCThesis@citesources[#1][#2]{#3}%
  }{%
    \cite[#1]{#3}\CUCThesis@citesources[#1]{#3}%
  }%
}

\newenvironment{reference}{
  \clearpage
  \phantomsection     % 超链接
  \markboth{参考文献}{}
  \addcontentsline{toc}{chapter}{参考文献}
  % 居中
  \begin{center}
    \heiti\zihao{3} \bfseries 参考文献
  \end{center}

}{}

% 作者简历及在学期间所取得的科研成果
\newenvironment{resume}{
  \clearpage
  \phantomsection     % 超链接
  \markboth{作者简历及在学期间所取得的科研成果}{}
  \addcontentsline{toc}{chapter}{作者简历及在学期间所取得的科研成果}
  % 居中
  \begin{center}
    \heiti\zihao{3} \bfseries 作者简历及在学期间所取得的科研成果
  \end{center}

  \newlist{achievements}{enumerate}{1}
  \setlist[achievements]{
    label      = [\arabic*],
    align      = left,
    leftmargin = 10mm,
    topsep     = 6bp,
    parsep     = 0bp,
    partopsep  = 0bp,
    itemsep    = 6bp,
    labelsep   = !,
    resume     = achievements,
  }
  \ctexset{
    section = {
      format    += \centering,
      numbering = false,
    },
    subsection = {
      format     += \centering,
      numbering  = false,
    },
  }%
}{}
% 致谢
\newenvironment{acknowledgements}{
  \clearpage
  \phantomsection     % 超链接
  \markboth{致 \quad 谢}{}
  \addcontentsline{toc}{chapter}{\texorpdfstring{致 \quad 谢}{致谢}}
  \pagestyle{nofoot}
  % 居中
  \begin{center}
    \heiti\zihao{3} \bfseries 致 \quad 谢
  \end{center}

}{\clearpage}
