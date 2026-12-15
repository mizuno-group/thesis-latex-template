\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{thesis}[2026/12/15 v0.7 Unofficial thesis layout]
\newif\ifcombined
\DeclareOption{combined}{\combinedtrue}
\newif\ifdoctoral
\newif\ifenglishbody
\newif\ifcoverlabel
\newif\ifcountcover
\newif\ifselftoc
\coverlabeltrue
\DeclareOption{master}{\doctoralfalse\countcovertrue\selftoctrue}
\DeclareOption{doctoral}{\doctoraltrue\countcoverfalse\selftocfalse}
\DeclareOption{english}{\englishbodytrue}
\DeclareOption{japanese}{\englishbodyfalse}
\DeclareOption{nolabel}{\coverlabelfalse}
\DeclareOption{countcover}{\countcovertrue}
\DeclareOption{selftoc}{\selftoctrue}
\DeclareOption{restart}{\countcoverfalse}
\DeclareOption{noselftoc}{\selftocfalse}
\ExecuteOptions{master,japanese}
\ProcessOptions\relax
\LoadClass[a4paper,oneside]{article}
\RequirePackage{iftex}
\ifLuaTeX
  \RequirePackage{luatexja-fontspec}
  \IfFontExistsTF{Times New Roman}{\setmainfont{Times New Roman}}{\setmainfont{TeX Gyre Termes}}
  \IfFontExistsTF{MS Mincho}{\setmainjfont[BoldFont=HaranoAjiMincho-Bold.otf]{MS Mincho}}%
    {\setmainjfont[BoldFont=HaranoAjiMincho-Bold.otf]{HaranoAjiMincho-Regular.otf}}
\else
  \RequireXeTeX
  \RequirePackage{fontspec}
  \setmainfont{Noto Serif CJK JP}
  \XeTeXlinebreaklocale "ja"
  \XeTeXlinebreakskip=0pt plus 0.08em
  \newfontfamily\thesisroman{Liberation Serif}
\fi
\providecommand\thesisroman{\rmfamily}
\RequirePackage[top=35mm,bottom=30mm,left=30mm,right=30mm,footskip=16mm]{geometry}
\RequirePackage{thesis}
\renewcommand\normalsize{\@setfontsize\normalsize{10.5bp}{18bp}%
  \abovedisplayskip=8bp \belowdisplayskip=8bp
  \abovedisplayshortskip=4bp \belowdisplayshortskip=6bp}
\normalsize
\setlength\parindent{10.5bp}
\setlength\parskip{0pt}
\ifenglishbody\setlength\parindent{2em}\fi
\newcommand\bodytext[2]{\ifenglishbody #2\else #1\fi}
\newcommand\field[2]{\textnormal{[\bodytext{#1}{#2}]}}
\newcommand\englishtitle[1]{\def\thesisenglish{#1}}
\englishtitle{}
\newcommand\doctorlabelsize{18bp}
\newcommand\translationsize{14bp}
\pagestyle{plain}
\raggedbottom
\newcommand\admissionyear[1]{\def\thesisyear{#1}}
\newcommand\laboratory[1]{\def\thesislab{#1}}
\newcommand\supervisor[1]{\def\thesisprof{#1}}
\newcommand\thesistype{\ifdoctoral 博士論文\else 修士論文\fi}
\renewcommand\maketitle{%
  \ifcountcover\else\thispagestyle{empty}\fi
  \begingroup\centering
  \ifdoctoral
    \vspace*{10mm}
    \ifcoverlabel{\bfseries\fontsize{\doctorlabelsize}{30bp}\selectfont\thesistype\par}\fi
    \vspace{30mm}
    \ifx\thesisenglish\@empty
      {\bfseries\fontsize{16bp}{26bp}\selectfont\@title\par}
    \else
      {\thesisroman\bfseries\fontsize{16bp}{24bp}\selectfont\thesisenglish\par}
      \vspace{4mm}
      \ifx\@title\@empty\else{\fontsize{\translationsize}{24bp}\selectfont（\@title）\par}\fi
    \fi
    \vfill{\bfseries\fontsize{16bp}{28bp}\selectfont\@author\par}
    \vspace*{26mm}
  \else
    \bfseries\vspace*{18mm}
    \ifcoverlabel{\fontsize{22bp}{34bp}\selectfont\thesistype\par}\fi
    \vspace{16mm}\fontsize{16bp}{33bp}\selectfont
    \ifenglishbody\ifx\thesisenglish\@empty\@title\else{\thesisroman\thesisenglish}\fi
    \else\@title\fi\par\vfill
    \raggedleft\thesisyear 年度入学\par
    \thesislab\quad\@author\par
    指導教員\quad\thesisprof\par
    \vspace*{14mm}
  \fi
  \endgroup\clearpage
  \ifcountcover\else\setcounter{page}{1}\fi}
\newcommand\thesisheading[1]{\par\noindent
  {\thesisroman\bfseries\fontsize{16bp}{30bp}\selectfont #1\par}\nobreak\smallskip}
\newcommand\thesischapter[1]{\clearpage\setcounter{section}{0}\setcounter{subsection}{0}%
  \thesisheading{#1}\addcontentsline{toc}{section}{#1}}
\renewcommand\tableofcontents{\clearpage\thesisheading{Contents}\ifselftoc\addcontentsline{toc}{section}{Contents}\fi%
  {\thesisroman\fontsize{14bp}{28bp}\selectfont\@starttoc{toc}}\clearpage}
\renewcommand*\l@section{\@dottedtocline{1}{0pt}{0pt}}
\renewcommand\section{\@startsection{section}{1}{0pt}{12bp}{4bp}%
  {\bfseries\fontsize{12bp}{22bp}\selectfont}}
\renewcommand\subsection{\@startsection{subsection}{2}{0pt}{8bp}{3bp}%
  {\bfseries\normalsize}}
\renewcommand\thesection{(\arabic{section})}
\renewcommand\thesubsection{(\arabic{section}-\arabic{subsection})}
\newcommand\topic[1]{\refstepcounter{section}\section*{\thesection\quad #1}}
\newcommand\subtopic[1]{\refstepcounter{subsection}\subsection*{\thesubsection\quad #1}}
\renewcommand\refname{References}
\RequirePackage{etoolbox}
\patchcmd{\thebibliography}{\section*{\refname}}{\thesischapter{References}}{}%
  {\ClassWarning{thesis}{Check bibliography heading}}
\endinput
