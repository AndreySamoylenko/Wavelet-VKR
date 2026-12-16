\ProvidesClass{details/practicumv1}[2026/07/25 V1.0 Андрей Чусов]
\NeedsTeXFormat{LaTeX2e}
\RequirePackage{expl3}

\ExplSyntaxOn
\int_zero_new:N \g_fefudoc_pct_version_int
\str_new:N \g_fefudoc_pct_print_str \str_gset:Nn \g_fefudoc_pct_print_str {oneside}
\keys_define:nn {details/practicumv1} {
	print.choices:nn = {oneside, twoside} {
		\str_set:Nn \g_fefudoc_pct_print_str \l_keys_choice_str
	},
	version.int_set:N = \g_fefudoc_pct_version_int
}

\bool_if:NT \g_fefudoc_draught_bool {
	\PassOptionsToClass{draft}{book}
}
\IfFormatAtLeastTF {2022/06/01} {
	\ProcessKeyOptions[details/practicumv1]
}{
	\RequirePackage{l3keys2e}
	\ProcessKeyOptions{details/practicumv1}
}
\LoadClass[\g_fefudoc_pct_print_str]{book}
\RequirePackage[russian]{babel}
\babelprovide[alph=lower, Alph=upper]{russian}
\RequirePackage[title=Список библиографических источников]{details/bibliography}
\RequirePackage[paper=a4paper]{geometry}
\RequirePackage{details/fontsv1}
\RequirePackage{details/fefudocelements}
\RequirePackage{details/contractions}
\RequirePackage[tableposition=above, figureposition=below]{caption}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{etoolbox}
\RequirePackage{details/counttotal}
\RequirePackage[pdfencoding=auto, hidelinks]{hyperref}
\RequirePackage[numbered, depth=3, openlevel=1]{bookmark}

\geometry{
	paperwidth = 210mm,
	paperheight = 297mm,
	left = 3cm,
	top = 2cm,
	right = 1.5cm,
	bottom = 2cm,
	footskip = 1cm,
	mag = 1000,
	a4paper
}

\dim_new:N \l_fefudoc_pct_tinyfontsize_dim \dim_set:Nn \l_fefudoc_pct_tinyfontsize_dim {7pt}
\dim_new:N \l_fefudoc_pct_scriptfontsize_dim \dim_set:Nn \l_fefudoc_pct_scriptfontsize_dim {8pt}
\dim_new:N \l_fefudoc_pct_footnotefontsize_dim \dim_set:Nn \l_fefudoc_pct_footnotefontsize_dim {9pt}
\dim_new:N \l_fefudoc_pct_smallfontsize_dim \dim_set:Nn \l_fefudoc_pct_smallfontsize_dim {11pt}
\dim_new:N \l_fefudoc_pct_normalfontsize_dim \dim_set:Nn \l_fefudoc_pct_normalfontsize_dim {12pt}
\dim_new:N \l_fefudoc_pct_largefontsize_dim \dim_set:Nn \l_fefudoc_pct_largefontsize_dim {14pt}
\dim_new:N \l_fefudoc_pct_Largefontsize_dim \dim_set:Nn \l_fefudoc_pct_Largefontsize_dim {16pt}
\dim_new:N \l_fefudoc_pct_LARGEfontsize_dim \dim_set:Nn \l_fefudoc_pct_LARGEfontsize_dim {17.28pt}
\dim_new:N \l_fefudoc_pct_hugefontsize_dim \dim_set:Nn \l_fefudoc_pct_hugefontsize_dim {20pt}
\dim_new:N \l_fefudoc_pct_Hugefontsize_dim \dim_set:Nn \l_fefudoc_pct_Hugefontsize_dim {22pt}

\int_compare:nNnTF \g_fefudoc_pct_version_int < 2 {
	\def\tiny  {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_tinyfontsize_dim}{1.2\l_fefudoc_pct_tinyfontsize_dim}{6.91pt}{8.4pt}{8.06pt}{8.4pt}}
	\def\scriptsize  {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_scriptfontsize_dim}{1.2\l_fefudoc_pct_scriptfontsize_dim}{8.06pt}{9.6pt}{9.21pt}{9.6pt}}
	\def\footnotesize  {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_footnotefontsize_dim}{1.2\l_fefudoc_pct_footnotefontsize_dim}{9.21pt}{10.8pt}{10.36pt}{10.8pt}}
	\def\small {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_smallfontsize_dim}{1.2\l_fefudoc_pct_smallfontsize_dim}{10.36pt}{13.2pt}{12.66pt}{13.2pt}}
	\def\normalsize  {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_normalfontsize_dim}{1.2\l_fefudoc_pct_normalfontsize_dim}{11.51pt}{14.4pt}{13.81pt}{14.4pt}}
	\def\large       {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_largefontsize_dim}{1.2\l_fefudoc_pct_largefontsize_dim}{13.81pt}{16.8pt}{16.115pt}{16.8pt}}
	\def\Large       {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_Largefontsize_dim}{1.2\l_fefudoc_pct_Largefontsize_dim}{16.11pt}{19.2pt}{18.42pt}{19.2pt}}
	\def\LARGE       {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_LARGEfontsize_dim}{1.25\l_fefudoc_pct_LARGEfontsize_dim}{18.42pt}{21.6pt}{19.89pt}{21.6pt}}
	\def\huge        {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_hugefontsize_dim}{1.2\l_fefudoc_pct_hugefontsize_dim}{19.89pt}{24pt}{23.03pt}{24pt}}
	\def\Huge        {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_pct_Hugefontsize_dim}{1.2\l_fefudoc_pct_Hugefontsize_dim}{23.02pt}{26.4pt}{25.32pt}{26.4pt}}
}{
	\def\tiny        {\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_tinyfontsize_dim}{1.2\l_fefudoc_pct_tinyfontsize_dim}}
	\def\scriptsize  {\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_scriptfontsize_dim}{1.2\l_fefudoc_pct_scriptfontsize_dim}}
	\def\footnotesize{\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_footnotefontsize_dim}{1.2\l_fefudoc_pct_footnotefontsize_dim}}
	\def\small       {\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_smallfontsize_dim}{1.2\l_fefudoc_pct_smallfontsize_dim}}
	\def\normalsize  {\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_normalfontsize_dim}{1.2\l_fefudoc_pct_normalfontsize_dim}}
	\def\large       {\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_largefontsize_dim}{1.2\l_fefudoc_pct_largefontsize_dim}}
	\def\Large       {\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_Largefontsize_dim}{1.2\l_fefudoc_pct_Largefontsize_dim}}
	\def\LARGE       {\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_LARGEfontsize_dim}{1.25\l_fefudoc_pct_LARGEfontsize_dim}}
	\def\huge        {\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_hugefontsize_dim}{1.2\l_fefudoc_pct_hugefontsize_dim}}
	\def\Huge        {\fefudoc_fonts_setsize:nn{\l_fefudoc_pct_Hugefontsize_dim}{1.2\l_fefudoc_pct_Hugefontsize_dim}}
}

\newdimen\titlefontsize\titlefontsize\l_fefudoc_pct_Largefontsize_dim
\newdimen\subtitlefontsize\subtitlefontsize\l_fefudoc_pct_largefontsize_dim
\newdimen\audiencefontsize\audiencefontsize\l_fefudoc_pct_largefontsize_dim
\newdimen\issuefontsize\issuefontsize\l_fefudoc_pct_largefontsize_dim
\newdimen\issuetypefontsize\issuetypefontsize\l_fefudoc_pct_normalfontsize_dim
\newdimen\recommendationfontsize\recommendationfontsize\l_fefudoc_pct_normalfontsize_dim

\cs_new_protected:Nn \__fefudoc_pct_titlefontsize: {\fefudoc_fonts_setsize:nn {\titlefontsize} {1.2\titlefontsize}}
\cs_new_protected:Nn \__fefudoc_pct_subtitlefontsize: {\fefudoc_fonts_setsize:nn {\subtitlefontsize} {1.2\titlefontsize}}
\cs_new_protected:Nn \__fefudoc_pct_audiencefontsize: {\fefudoc_fonts_setsize:nn {\audiencefontsize} {1.2\titlefontsize}}
\cs_new_protected:Nn \__fefudoc_pct_issuefontsize: {\fefudoc_fonts_setsize:nn {\issuefontsize} {1.2\issuefontsize}}
\cs_new_protected:Nn \__fefudoc_pct_issuetypefontsize: {\fefudoc_fonts_setsize:nn {\issuetypefontsize} {1.2\issuetypefontsize}}
\cs_new_protected:Nn \__fefudoc_pct_recommendationfontsize: {\fefudoc_fonts_setsize:nn {\recommendationfontsize} {1.2\recommendationfontsize}}

\newdimen\pct@parindent\pct@parindent1.25cm
\newskip\pct@parskip\pct@parskip\z@ plus1em minus 0.1em
\newcount\pct@secsecvpenalty\pct@secsecvpenalty\@highpenalty

\pagestyle{empty}

\hbadness=10000

\captionsetup[figure]
{
	name={Рис.},
	font={small},
	justification={centering},
	labelsep={period},
	labelformat=simple,
	%figurewithin=section
}
\DeclareCaptionLabelFormat{fefudoc/practicum/table}{\hspace*{\fill}#1~#2}
\captionsetup[table]
{
	name={Таблица},
	textfont={small, bf},
	labelfont=small,
	labelformat=fefudoc/practicum/table,
	justification={centering},
	labelsep={newline},
	singlelinecheck=false
}
\counterwithin*{figure}{section}
\counterwithin*{table}{section}

\int_compare:nNnT \g_fefudoc_pct_version_int > 1 {
	\hook_gput_code:nnn {env/figure/after} {.} {\goodbreak}
	\hook_gput_code:nnn {env/table/after} {.} {\goodbreak}
}

\AtBeginDocument{
	%algorithm2e redefinition in case it is used
	\if_cs_exist:N \algocf@captiontext
		\RenewDocumentCommand{\algocf@captiontext}{mm}{
			Алгоритм~\thealgocf{}.~\AlCapNameFnt{}#2
		}
	\fi:
	%tabularray definitions in case the package is used
	\if_cs_exist:N \DeclareTblrTemplate
		\DeclareTblrTemplate{caption-tag}{fefudoc/practicum} {
			\small\normalfont\UseTblrTemplate{caption-tag}{normal}
		}
		\DeclareTblrTemplate{caption-sep}{fefudoc/practicum} {\par}
		\DeclareTblrTemplate{caption-text}{fefudoc/practicum} {
			\small\bfseries\UseTblrTemplate{caption-text}{normal}
		}
		\DeclareTblrTemplate{caption-base}{fefudoc/practicum}{
			\raggedleft\UseTblrTemplate{caption-tag}{fefudoc/practicum}
			\UseTblrTemplate{caption-sep}{fefudoc/practicum}
			\centering\UseTblrTemplate{caption-text}{fefudoc/practicum}
		}
		\DeclareTblrTemplate{caption}{fefudoc/practicum}{
			\centering\UseTblrTemplate{caption-base}{fefudoc/practicum}\par
		}
		\DeclareTblrTemplate{conthead-text}{fefudoc/practicum}{(продолжение)}
		\DeclareTblrTemplate{middlehead}{fefudoc/practicum}{
			\centering\UseTblrTemplate{caption-base}{fefudoc/practicum}
			\UseTblrTemplate{conthead-pre}{default}
			\itshape\UseTblrTemplate{conthead-text}{fefudoc/practicum}\normalfont\par
		}
		\DeclareTblrTemplate{lasthead}{fefudoc/practicum}{
			\centering\UseTblrTemplate{caption-base}{fefudoc/practicum}
			\UseTblrTemplate{conthead-pre}{default}
			\itshape(окончание)\normalfont\par
		}
		\DeclareTblrTemplate{firstfoot, middlefoot}{fefudoc/practicum} {}
		\SetTblrTemplate{caption-tag, caption-sep, caption-text, caption, middlehead, lasthead, firstfoot, middlefoot, conthead-text}{fefudoc/practicum}
	\fi:
}

\counterwithin*{equation}{section}  % implement desired numbering system

\renewcommand\cfttoctitlefont{\normalfont\normalsize}
\renewcommand\cftpartfont{\normalfont\normalsize}
\renewcommand\cftpartpagefont{\normalfont\normalsize}
\renewcommand\cftchapfont{\normalfont\normalsize}
\renewcommand\cftchappagefont{\normalfont\normalsize}
\renewcommand\cftsecpagefont{\normalfont\normalsize}
\renewcommand\cftsecfont{\normalfont\normalsize}
\setlength\cftbeforetoctitleskip{-1em}
\setlength\cftaftertoctitleskip{-1em}
\setlength\cftbeforepartskip{-1ex}
\setlength\cftbeforechapskip{-1ex}
\setlength\cftbeforesecskip{-1ex}
\renewcommand\cftparskip{6pt}
\renewcommand\cftsecindent{\z@}
\renewcommand\cftpartnumwidth{\z@}
\renewcommand\cftchapnumwidth{\z@}
\renewcommand\cftsecnumwidth{\z@}
\renewcommand{\cftpartleader}{\cftdotfill{0}}
\renewcommand{\cftchapleader}{\cftdotfill{0}}
\renewcommand{\cftsecleader}{\cftdotfill{0}}
\renewcommand{\cftsubsecleader}{\cftdotfill{0}}
\renewcommand{\cftmarktoc}{}
\setcounter{tocdepth}{1}
%\cftsetindents{section}{2ex}{2ex}
%\cftsetindents{subsection}{\z@}{\z@}
\addtocontents{toc}{\protect\thispagestyle{empty}}

\def\fps@figure{htbp}
\def\fps@table{htbp}
\setcounter{totalnumber}{5}
\setcounter{topnumber}{5}
\renewcommand{\topfraction}{.9}
\renewcommand{\textfraction}{.1}
\renewcommand{\bottomfraction}{.9}
\renewcommand{\floatpagefraction}{0.8}

\interfootnotelinepenalty=\@M

\AtBeginDocument{
	\renewcommand\contentsname{\hspace{\fill}{\bfseries{}ОГЛАВЛЕНИЕ}\hspace*{\fill}\vspace{1em}\par\nobreak\global\@nobreaktrue\clubpenalty\@M}
	\let\@toc\tableofcontents
	\renewcommand\tableofcontents{\clearpage\@toc\thispagestyle{empty}\normalsize}
}

\pdfstringdefDisableCommands{
	\def\XeLaTeX{XeLaTeX}
}

\cs_new_protected:Nn \fefudoc_pct_remove_trailing_period:N {
	\regex_replace_once:nnN {(.*)\.$} {\1} #1
}

\cs_new_protected:Nn \fefudoc_pct_correct_quoting:N {\regex_replace_all:nnN {"([^"]*?)"}{«\1»} #1}

\newif\if@pct@afteranysectiontitle\@pct@afteranysectiontitlefalse
\newif\if@pct@afterpartorsection\@pct@afterpartorsectionfalse
\newif\if@pct@insidepart\@pct@insidepartfalse
\newif\if@pct@insidepartorsection\@pct@insidepartorsectionfalse

\newcounter{pct@part}
\newcounter{pct@section}
\counterwithin*{pct@section}{pct@part}
\newcounter{pct@wrk} %номер работы
\counterwithin*{pct@wrk}{pct@section}
\newcounter{pct@subsection}[pct@wrk]
\newcounter{pct@subsubsection}[pct@subsection]
\def\theworknumber{\thepct@wrk}
\let\thelabnumber\theworknumber
\let\thepracticenumber\theworknumber

\def\pct@addpart#1{
	{\centering\bfseries#1\par}
	\parindent\pct@parindent
	\nobreak\global\@nobreaktrue\clubpenalty\@M
}

\NewDocumentCommand{\pct@part}{som} {
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_pct_remove_trailing_period:N \l_tmpa_tl
	\fefudoc_pct_correct_quoting:N \l_tmpa_tl
	\str_if_eq:eeTF{\str_foldcase:V \l_tmpa_tl}{\str_foldcase:n{введение}}{\pagestyle{plain}}{
		\str_if_eq:eeTF{\str_foldcase:V \l_tmpa_tl}{\str_foldcase:n{предисловие}}{\pagestyle{plain}}{}}
	\clearpage
	\parindent\z@
	\IfBooleanTF{#1}{
		\tl_set:Ne \l_tmpb_tl {\text_uppercase:n{\tl_use:N \l_tmpa_tl}}
	}{
		\refstepcounter{pct@part}
		\tl_set:Ne \l_tmpb_tl {ЧАСТЬ\ \protect{\thepct@part}.\ \text_uppercase:n{\tl_use:N \l_tmpa_tl}}
	}
	\pct@addpart{\tl_use:N \l_tmpb_tl}
	\addcontentsline{toc}{part}{\tl_use:N \l_tmpb_tl}
	\@pct@afteranysectiontitletrue\@pct@afterpartorsectiontrue
	\everypar{\@pct@afteranysectiontitlefalse\@pct@afterpartorsectionfalse\global\@nobreakfalse\everypar{}}
	\@pct@insideparttrue
	\@pct@insidepartorsectiontrue
	\IfValueT{#2}{\label{#2}}
	\vskip1ex plus 0.5ex minus 0.2ex
}

%\NewDocumentCommand{\pct@appendix}{som} {
%	\tl_set:Nn \l_tmpa_tl {#3}
%	\fefudoc_pct_remove_trailing_period:N \l_tmpa_tl
%	\clearpage
%	\parindent\z@
%	\IfBooleanTF{#1}{
%		\captionsetup*[figure]{figurewithin=none}
%		\captionsetup*[table]{tablewithin=none}
%		\setcounter{figure}{\z@}
%		\setcounter{table}{\z@}
%		\pct@addchapter{Приложение\\\tl_use:N \l_tmpa_tl}
%		\addcontentsline{toc}{chapter}{Приложение.\ \tl_use:N \l_tmpa_tl}
%	}{
%		\refstepcounter{appendix}
%		\pct@addchapter{Приложение\ \protect{\@Alph\theappendix}\\\tl_use:N \l_tmpa_tl}
%		\addcontentsline{toc}{chapter}{Приложение\ \protect{\@Alph\theappendix}.\ \tl_use:N \l_tmpa_tl}
%	}
%	\@pct@aftersectiontrue\everypar{\@pct@aftersectionfalse\everypar{}}
%	\IfValueT{#2}{\label{#2}}
%	\vskip1ex plus 0.5ex minus 0.2ex
%}

\RenewDocumentCommand{\part}{}{\pct@part}

\RenewDocumentCommand{\chapter}{}{\ClassError{details/practicumv1}{Главы\ не\ поддерживаются\ документами\ типа\ "Практикум".}}

\NewDocumentCommand{\pct@addsection}{m}{
	{\centering\bfseries#1\par}
	\nobreak\global\@nobreaktrue\clubpenalty\@M
	\parindent\pct@parindent
}

\NewDocumentCommand{\pct@section}{som}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_pct_correct_quoting:N \l_tmpa_tl
	\fefudoc_pct_remove_trailing_period:N \l_tmpa_tl
	\@pct@insidepartorsectionfalse
	\str_if_eq:eeTF{\str_foldcase:V \l_tmpa_tl}{\str_foldcase:n{введение}}{\pagestyle{plain}}{
		\str_if_eq:eeTF{\str_foldcase:V \l_tmpa_tl}{\str_foldcase:n{предисловие}}{\pagestyle{plain}}{\@pct@insidepartorsectiontrue}}
	\if@pct@afterpartorsection\ifhmode\par\fi\addvspace{1ex plus 0.5ex minus 0.1ex}\penalty\pct@secsecvpenalty\else\clearpage\fi
	\parindent\z@
	\if@pct@insidepart
		\IfBooleanTF {#1} {
			\tl_set_eq:NN \l_tmpb_tl \l_tmpa_tl
		}{
			\refstepcounter{pct@section}
			\tl_set:Nx \l_tmpb_tl {Раздел\ \protect{\thepct@section}.\ \tl_use:N \l_tmpa_tl}
		}
	\else
		\IfBooleanTF {#1} {
			\tl_set:Nx \l_tmpb_tl {\text_uppercase:n{\tl_use:N \l_tmpa_tl}}
		}{
			\refstepcounter{pct@section}
			\tl_set:Nx \l_tmpb_tl {РАЗДЕЛ\ \protect{\thepct@section}.\ \text_uppercase:n{\tl_use:N \l_tmpa_tl}}
		}
	\fi
	\addcontentsline{toc}{chapter}{\tl_use:N \l_tmpb_tl}
	\pct@addsection{\tl_use:N \l_tmpb_tl}
	\@pct@afteranysectiontitletrue\@pct@afterpartorsectiontrue
	\everypar{\@pct@afteranysectiontitlefalse\@pct@afterpartorsectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip1ex plus 0.5ex minus 0.2ex
}

\RenewDocumentCommand{\section}{}{\pct@section}

\NewDocumentCommand{\work}{oom}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_pct_correct_quoting:N \l_tmpa_tl
	\fefudoc_pct_remove_trailing_period:N \l_tmpa_tl
	\if@pct@afterpartorsection\ifhmode\par\fi\addvspace{1ex plus 0.5ex minus 0.1ex}\penalty\pct@secsecvpenalty\else\clearpage\fi
	\parindent\z@
	\refstepcounter{pct@wrk}
	\IfValueTF{#2} {
		\tl_set:Ne \l_tmpb_tl {#2}
		\regex_replace_once:nnN {\s*$} {\ } \l_tmpb_tl
	}{
		\tl_clear:N \l_tmpb_tl
	}
	\if@pct@insidepartorsection
		\addcontentsline{toc}{section}{\tl_use:N \l_tmpb_tl \protect{\thepct@wrk}.\ \tl_use:N \l_tmpa_tl}
	\else
		\addcontentsline{toc}{section}{\tl_use:N \l_tmpb_tl \protect{\thepct@wrk}.\ \text_uppercase:n{\tl_use:N \l_tmpa_tl}}
	\fi
	{\centering\bfseries \tl_use:N \l_tmpb_tl \protect{\thepct@wrk}\par\vskip1em\text_uppercase:n{\tl_use:N \l_tmpa_tl}\par\vskip1.2em}
	\nobreak\global\@nobreaktrue\clubpenalty\@M
	\parindent\pct@parindent
	\@pct@afteranysectiontitletrue\everypar{\@pct@afteranysectiontitlefalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#1}{\label{#1}}
	\vskip1ex plus 0.5ex minus 0.2ex
}

\NewDocumentCommand{\lab}{om}{
	\work[#1][Лабораторная\ работа\ №]{#2}
}
\NewDocumentCommand{\practice}{om}{
	\work[#1][Практическое\ занятие\ №]{#2}
}

\NewDocumentCommand{\pct@addsubsection}{m}{
	{\centering\bfseries#1\par}
	\nobreak\global\@nobreaktrue\clubpenalty\@M
	\parindent\pct@parindent
}

\NewDocumentCommand{\pct@subsection}{som}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_pct_correct_quoting:N \l_tmpa_tl
	\fefudoc_pct_remove_trailing_period:N \l_tmpa_tl
	\parindent\z@\ifhmode\par\fi
	\addvspace{1ex plus 0.5ex minus 0.1ex}
	\if@pct@afteranysectiontitle\penalty\pct@secsecvpenalty\fi
	\IfBooleanTF{#1}{
		\addcontentsline{toc}{subsection}{\tl_use:N \l_tmpa_tl}
		\pct@addsubsection{\tl_use:N \l_tmpa_tl}
	}{
		\refstepcounter{pct@subsection}
		\addcontentsline{toc}{subsection}{\protect{\thepct@subsection}.\ \tl_use:N \l_tmpa_tl}
		\pct@addsubsection{\protect{\thepct@subsection}.\ \tl_use:N \l_tmpa_tl}
	}
	\@pct@afteranysectiontitletrue\everypar{\@pct@afteranysectiontitlefalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip1ex plus 0.5ex minus 0.2ex
}

\RenewDocumentCommand{\subsection}{}{\pct@subsection}

\NewDocumentCommand{\pct@addsubsubsection}{m}{
	{\centering\itshape\bfseries#1\par}
	\nobreak\global\@nobreaktrue\clubpenalty\@M
}

\NewDocumentCommand{\pct@subsubsection}{som}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_pct_correct_quoting:N \l_tmpa_tl
	\tl_set_eq:NN \l_tmpb_tl \l_tmpa_tl
	\fefudoc_pct_remove_trailing_period:N \l_tmpb_tl
	\ifhmode\par\fi
	\parindent\z@
	\addvspace{0.5em plus 0.5em minus 0.1em}
	\if@pct@afteranysectiontitle\penalty\pct@secsecvpenalty\fi
	\IfBooleanTF{#1}{
		\addcontentsline{toc}{subsubsection}{\tl_use:N \l_tmpb_tl}
		\pct@addsubsubsection{\tl_use:N \l_tmpa_tl}
	}{
		\refstepcounter{pct@subsubsection}
		\addcontentsline{toc}{subsubsection}{\protect{\thepct@subsubsection}\ \tl_use:N \l_tmpb_tl}
		\pct@addsubsubsection{\protect{\thepct@subsubsection}.\ \tl_use:N \l_tmpa_tl}
	}
	\parindent\pct@parindent
	\@pct@afteranysectiontitletrue\everypar{\@pct@afteranysectiontitlefalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip1ex plus 0.5ex minus 0.2ex
}

\RenewDocumentCommand{\subsubsection}{}{\pct@subsubsection}

\NewDocumentCommand{\pct@paragraph}{som}{
	\ifhmode\par\fi
	\if@pct@afteranysectiontitle\@pct@afteranysectiontitlefalse\penalty\pct@secsecvpenalty\everypar{}\else\@afterindenttrue\if@nobreak\everypar{}\else\addvspace{2.5ex plus 1ex minus.2ex}\penalty\@M\fi\fi
	\noindent{\bfseries #3}\global\@nobreakfalse\clubpenalty\@M\everypar{}
	\hskip1em\ignorespaces
}

\RenewDocumentCommand{\paragraph}{}{\pct@paragraph}

\NewDocumentCommand{\pct@subparagraph}{som}{
	\ifhmode\par\fi
	\if@pct@afteranysectiontitle\@pct@afteranysectiontitlefalse\penalty\pct@secsecvpenalty\everypar{}\else\@afterindenttrue\if@nobreak\everypar{}\else\addvspace{2.5ex plus 1ex minus.2ex}\penalty\@M\fi\fi
	{\bfseries #3}\global\@nobreakfalse\clubpenalty\@M\everypar{}
	\hskip1em\ignorespaces
}

\RenewDocumentCommand{\subparagraph}{}{\pct@subparagraph}

\RenewDocumentCommand{\appendix}{}{\par
	\newcounter{appendix}
	\committotalcounters{}
	\renewcommand{\appendixname}{}
	\gdef\thechapter{\@Alph\c@appendix}
	\renewcommand{\chapter}{\pct@appendix}
}

\newcounter{itemlistctr}
\newcommand{\makenumlabel}[1]{#1.\hfill}
\newenvironment{itemlist}
{
	\begin{list}
    {\arabic{itemlistctr}}
    {\usecounter{itemlistctr}
     \setlength{\labelwidth}{1cm}
     \setlength{\labelsep}{0cm}
     \setlength{\leftmargin}{\z@}
     \setlength{\rightmargin}{\z@}
     \setlength{\itemindent}{2cm}
     \setlength{\itemsep}{\z@}
     \setlength{\parsep}{\z@}
     \setlength{\parskip}{\z@}
     \setlength{\partopsep}{\z@}
     \let\makelabel=\makenumlabel
    }
}
{\end{list}}

\defbibenvironment{bibliography}{\begin{itemlist}}{\end{itemlist}}{\item}
\renewbibmacro*{url}{\printfield[url]{urlraw}}

\RequirePackage{details/decode_specialty}

\NewExpandableDocumentCommand{\decodespecialty}{m}{
	\fefudoc_decode_specialty:e {#1}
}
\NewDocumentCommand {\authors} {m} {
	\seq_if_empty:NTF {\g_fefudoc_pct_author_name_seq} {} {\ClassError{details/practicumv1}{Авторы~указаны~более~одного~раза}}
	\clist_set:Nn \l_tmpa_clist {#1}
	\clist_use:Nn \l_tmpa_clist {}
}
\seq_gclear_new:N \g_fefudoc_pct_author_name_seq
\seq_gclear_new:N \g_fefudoc_pct_author_degree_seq
\seq_gclear_new:N \g_fefudoc_pct_author_employment_seq
\seq_gclear_new:N \g_fefudoc_pct_author_affiliation_seq
\cs_new_protected:Nn \fefudoc_pct_normalize_affiliation:N {\regex_replace_once:nnN {^([^,]+),\ *([\w\-А-Яа-я]+)$}{\1\ \(\2\)} #1}
\DeclareDocumentCommand{\author} {m m O{Дальневосточный~федеральный~университет~(Владивосток)} m} {
	\seq_put_right:Nn \g_fefudoc_pct_author_degree_seq{#1}
	\seq_put_right:Nn \g_fefudoc_pct_author_employment_seq{#2}
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_pct_normalize_affiliation:N \l_tmpa_tl
	\seq_put_right:NV \g_fefudoc_pct_author_affiliation_seq \l_tmpa_tl
	\seq_put_right:Nn \g_fefudoc_pct_author_name_seq {#4}
}
\NewDocumentCommand{\theauthorname}{O{1}} {
	\seq_item:Nn \g_fefudoc_pct_author_name_seq {#1}
}
\NewDocumentCommand{\theauthordegree}{O{1}} {
	\seq_item:Nn \g_fefudoc_pct_author_degree_seq {#1}
}
\NewDocumentCommand{\theauthoremployment} {O{1}} {
	\seq_item:Nn \g_fefudoc_pct_author_employment_seq{#1}
}
\tl_gclear_new:N \g_fefudoc_pct_institute_tl
\NewDocumentCommand{\institute}{m}{\tl_gset:Nn \g_fefudoc_pct_institute_tl {#1}}
\NewDocumentCommand{\theinstitute}{} {\tl_use:N \g_fefudoc_pct_institute_tl}
\tl_gclear_new:N \g_fefudoc_pct_udc_tl
\NewDocumentCommand{\udc}{m}{\tl_gset:Nn \g_fefudoc_pct_udc_tl {#1}}
\NewDocumentCommand{\theudc}{}{\tl_use:N \g_fefudoc_pct_udc_tl}
\tl_gclear_new:N \g_fefudoc_pct_bbc_tl
\NewDocumentCommand{\bbc}{m}{\tl_gset:Nn \g_fefudoc_pct_bbc_tl {#1}}
\NewDocumentCommand{\thebbc}{}{\tl_use:N \g_fefudoc_pct_bbc_tl}
\tl_gclear_new:N \g_fefudoc_pct_amark_tl
\NewDocumentCommand{\amark}{m}{\tl_gset:Nn \g_fefudoc_pct_amark_tl {#1}}
\NewDocumentCommand{\theamark}{}{\tl_use:N \g_fefudoc_pct_amark_tl}
\tl_gclear_new:N \g_fefudoc_pct_isbn_tl
\NewDocumentCommand{\isbn}{m}{\tl_gset:Nn \g_fefudoc_pct_isbn_tl {#1}}
\NewDocumentCommand{\theisbn}{}{\tl_use:N \g_fefudoc_pct_isbn_tl}
\tl_gclear_new:N \g_fefudoc_pct_copyrighttext_tl
\NewDocumentCommand{\copyrighttext}{m}{\tl_gset:Nn \g_fefudoc_pct_copyrighttext_tl {#1}}
\NewDocumentCommand{\thecopyrighttext}{}{\tl_use:N \g_fefudoc_pct_copyrighttext_tl}
\tl_new:N \g_fefudoc_pct_location_tl
\tl_gset:Nn \g_fefudoc_pct_location_tl {Владивосток}
\NewDocumentCommand{\location}{m}{\tl_gset:Nn \g_fefudoc_pct_location_tl {#1}}
\NewDocumentCommand{\thelocation}{}{\tl_use:N \g_fefudoc_pct_location_tl}
\NewDocumentCommand{\theyear}{}{\the\year}
\tl_gclear_new:N \g_fefudoc_pct_title_tl
\RenewDocumentCommand{\title}{m}{\tl_gset:Nn \g_fefudoc_pct_title_tl {#1} \fefudoc_pct_correct_quoting:N \g_fefudoc_pct_title_tl}
\NewExpandableDocumentCommand{\thetitle}{}{\tl_use:N \g_fefudoc_pct_title_tl}
\tl_gclear_new:N \g_fefudoc_pct_subtitle_tl
\NewDocumentCommand{\subtitle}{m}{\tl_gset:Nn \g_fefudoc_pct_subtitle_tl {#1} \fefudoc_pct_correct_quoting:N \g_fefudoc_pct_subtitle_tl}
\NewDocumentCommand{\thesubtitle}{}{\tl_use:N \g_fefudoc_pct_subtitle_tl}
\tl_gclear_new:N \g_fefudoc_pct_audience_tl
\NewDocumentCommand{\audience}{m}{\tl_gset:Nn \g_fefudoc_pct_audience_tl {#1} \fefudoc_pct_correct_quoting:N \g_fefudoc_pct_audience_tl}
\NewDocumentCommand{\theaudience}{}{\tl_use:N \g_fefudoc_pct_audience_tl}
\tl_gclear_new:N \g_fefudoc_pct_issue_tl
\NewDocumentCommand{\issue}{m}{\tl_gset:Nn \g_fefudoc_pct_issue_tl {#1}}
\NewDocumentCommand{\theissue}{}{\tl_use:N \g_fefudoc_pct_issue_tl}
\tl_gclear_new:N \g_fefudoc_pct_issuetype_tl
\NewDocumentCommand{\issuetype}{m}{\tl_gset:Nx \g_fefudoc_pct_issuetype_tl {#1}}
\NewDocumentCommand{\theissuetype}{}{\tl_use:N \g_fefudoc_pct_issuetype_tl}
\tl_gclear_new:N \g_fefudoc_pct_recommendation_tl
\NewDocumentCommand{\recommendation}{m}{\tl_gset:Nn \g_fefudoc_pct_recommendation_tl {#1}}
\NewDocumentCommand{\therecommendation}{}{\tl_use:N \g_fefudoc_pct_recommendation_tl}
\tl_gclear_new:N \g_fefudoc_pct_sysreq_tl
\NewDocumentCommand{\systemrequirements}{m}{\tl_gset:Nn \g_fefudoc_pct_sysreq_tl {#1}}
\NewDocumentCommand{\thesystemrequirements}{}{\tl_use:N \g_fefudoc_pct_sysreq_tl}
\tl_gclear_new:N \g_fefudoc_pct_pubdate_tl
\NewDocumentCommand{\publicationdate}{m}{\tl_gset:Nn \g_fefudoc_pct_pubdate_tl {#1}}
\NewDocumentCommand{\thepublicationdate}{}{\tl_use:N \g_fefudoc_pct_pubdate_tl}
\tl_gclear_new:N \g_fefudoc_pct_puburl_tl
\NewDocumentCommand{\publicationurl}{m}{\tl_gset:Nn \g_fefudoc_pct_puburl_tl {#1}}
\NewDocumentCommand{\thepublicationurl}{}{
	\tl_set:Ne \l_tmpa_tl {\tl_to_str:N \g_fefudoc_pct_puburl_tl}
	\regex_replace_all:nnN {(.)} {\c{allowbreak}\1} \l_tmpa_tl
	\special{pdf:bann<</Subtype/Link/BS<</Type/Border/W\ 0.0 /S/S>>/A<</S/URI/URI(\tl_to_str:N \g_fefudoc_pct_puburl_tl)>>>>}\l_tmpa_tl\special{pdf:eann}
}
\tl_gclear_new:N \g_fefudoc_pct_pubformat_tl
\NewDocumentCommand{\publicationformat}{m}{\tl_gset:Nn \g_fefudoc_pct_pubformat_tl {#1}}
\NewDocumentCommand{\thepublicationformat}{}{\tl_use:N \g_fefudoc_pct_pubformat_tl}
\NewDocumentEnvironment{annotation} {+b}{}{\tl_gset:Nn \g_fefudoc_pct_annotation_tl {#1}}
\seq_new:N \g_fefudoc_pct_keywords_ru_seq
\seq_new:N \g_fefudoc_pct_keywords_en_seq
\NewDocumentEnvironment{keywords}{O{ru}+b}{
	\tl_set:Nx \l_tmpa_tl {#1}
	\str_case_e:nnF {\str_foldcase:V{\l_tmpa_tl}} {
		{\str_foldcase:n{ru}}{\seq_gset_split:Nnn\g_fefudoc_pct_keywords_ru_seq {,} {#2}}
		{\str_foldcase:n{en}}{\seq_gset_split:Nnn\g_fefudoc_pct_keywords_en_seq {,} {#2}}
	}{\ClassError{details/workbook}{Unsupported~keywords~language~\str_foldcase:V \l_tmpa_tl}}
}{}
\NewDocumentEnvironment{publisherblock}{}{}{}
\seq_gclear_new:N \g_fefudoc_pct_pub_info_seq
\NewDocumentEnvironment{publisherinfo}{+b}{
	\seq_gput_right:Nn \g_fefudoc_pct_pub_info_seq {#1}
}{}

\NewDocumentCommand{\publicationinfo}{+m}{
	\seq_gput_right:Nn \g_fefudoc_pct_pub_info_seq {#1}
}

\RenewDocumentCommand{\titlepage}{} {
	\large
	\setlength{\parindent}{\z@}
	\begin{minipage}{\textwidth}
		\sffamily
		\begin{center}
			Дальневосточный~федеральный~университет
			\normalsize\\
			\theinstitute{}
		\end{center}
	\end{minipage}
	\vspace{7em}
	\par
	\begin{minipage}{\textwidth}
	\begin{center}
		\seq_clear:N \l_tmpa_seq
		\seq_map_inline:Nn \g_fefudoc_pct_author_name_seq {
			\seq_put_right:Nn \l_tmpa_seq {\fefudoc_fullname_to_initials_lastname:e {##1}}
		}
		\LARGE
		\seq_use:Nn \l_tmpa_seq {,~}\par
		\vspace{3em}
		\__fefudoc_pct_titlefontsize:
		\bfseries\text_uppercase:n {\thetitle}\normalfont\par
		\tl_if_empty:NF \g_fefudoc_pct_subtitle_tl {\__fefudoc_pct_subtitlefontsize:\bfseries\vspace{1.5em}\text_uppercase:n{\g_fefudoc_pct_subtitle_tl}\normalfont\par}
		\tl_if_empty:NF \g_fefudoc_pct_audience_tl {\__fefudoc_pct_audiencefontsize:\vspace{1.5em}\tl_use:N \g_fefudoc_pct_audience_tl\par}
		\tl_if_empty:NF \g_fefudoc_pct_issue_tl {\__fefudoc_pct_issuefontsize:\vspace{1.5em}\tl_use:N \g_fefudoc_pct_issue_tl\par}
		\tl_if_empty:NF \g_fefudoc_pct_issuetype_tl {\__fefudoc_pct_issuetypefontsize:\vspace{1em}\large\tl_use:N \g_fefudoc_pct_issuetype_tl\par}
		\tl_if_empty:NF \g_fefudoc_pct_recommendation_tl {\__fefudoc_pct_recommendationfontsize:\itshape\vspace{1.5em}Рекомендовано\par\tl_use:N \g_fefudoc_pct_recommendation_tl\normalfont\par}
		\bool_if:NT \g_fefudoc_draught_bool {
			\vspace{1ex}
			\small
			\int_compare:nNnTF {\seq_count:N \g_fefudoc_pct_author_name_seq} = {1} {
				Я\ подтверждаю
			}{
				Мы\ подтверждаем
			}
			,\ что\ эта\ работа\ является\ оригинальной\ и\ не\ была\ опубликована\ в\ другом\ месте.\ В\ настоящее\ время\ она\ не\ рассматривается\ для\ публикации\ в\ каком-либо\ другом\ издательстве.\\
			\vspace{1em}
			\seq_map_indexed_inline:Nn \l_tmpa_seq {
				\int_compare:nNnTF ##1 < {\seq_count:N \l_tmpa_seq} {
					\addunderlinedrow{\widerow{X}{} & \underlinedrow[3cm]{} & /\ ##2\ /, & \widerow{X}{}}
					\vspace{1ex}
				}{
					\addunderlinedrow{\widerow{X}{} & \underlinedrow[3cm]{} & /\ ##2\ /. & \widerow{X}{}}
				}
			}
		}
	\end{center}\end{minipage}
	\vspace*{\fill}
	\begin{center}
		\sffamily\normalsize
		\includegraphics[width=1.8cm, height=2.5cm]{details/leo-logo}\par
		\thelocation\par
		Издательство\ Дальневосточного\ федерального\ университета\par
		\the\year\par
		\normalfont\normalsize
	\end{center}
	\clearpage
}

\NewDocumentEnvironment{copyrightpage}{}{
	\fontsize{10pt}{11pt}\selectfont\setlength{\parindent}{\z@}\sffamily
	\begin{minipage}{\textwidth}
		УДК\ \theudc{}\\
		ББК\ \thebbc{}\\
		\hspace*{\widthof{ББК~}}\theamark
	\end{minipage}
	\par\small
}{
	\vspace{1em}\normalfont\setlength{\parindent}{\pct@parindent}
	\begin{center}
		\int_compare:nNnTF {\seq_count:N \g_fefudoc_pct_author_name_seq} < {2} {
			\textit{Автор}\par
			\textbf{\seq_item:Nn \g_fefudoc_pct_author_name_seq {1}}~---~
			\clist_clear:N \l_tmpa_clist
			\tl_set:Ne \l_tmpa_tl {\seq_item:Nn \g_fefudoc_pct_author_degree_seq {1}}
			\tl_if_empty:NF \l_tmpa_tl {
				\clist_put_right:Ne \l_tmpa_clist {\fefudoc_abbreviate_degree_short:e {\l_tmpa_tl}}
			}
			\clist_put_right:Nx \l_tmpa_clist {\seq_item:Nn \g_fefudoc_pct_author_employment_seq {1}}
			\clist_use:Nn \l_tmpa_clist {,~}\par
			\tl_set:Nx \l_tmpa_tl {\seq_item:Nn \g_fefudoc_pct_author_affiliation_seq {1}}
			\regex_replace_once:nnNF {^([^\(]*)\(([\w\-А-Яа-я]+)\)$} {\c{textit}{\1}\ \(\2\)} \l_tmpa_tl {
				\ClassWarning{details/workbook1}{Unrecognized~author~affiliation~pattern}
			}
			\tl_use:N \l_tmpa_tl\par
		}{
			\textit{Авторы}\par
			\seq_set_eq:NN \l_tmpa_seq \g_fefudoc_pct_author_affiliation_seq
			\seq_remove_duplicates:N \l_tmpa_seq
			\int_compare:nNnTF {\seq_count:N \l_tmpa_seq} = {1} {
				\int_set:Nn \l_tmpa_int {1}
				\int_set:Nn \l_tmpb_int {\seq_count:N \g_fefudoc_pct_author_name_seq}
				\int_do_while:nn {\l_tmpa_int <= \l_tmpb_int} {
					\textbf{\seq_item:Nn \g_fefudoc_pct_author_name_seq {\int_use:N \l_tmpa_int}}~---~
					\clist_clear:N \l_tmpa_clist
					\tl_set:Ne \l_tmpa_tl {\seq_item:Nn \g_fefudoc_pct_author_degree_seq {\int_use:N \l_tmpa_int}}
					\tl_if_empty:NF \l_tmpa_tl {
						\clist_put_right:Ne \l_tmpa_clist {\fefudoc_abbreviate_degree_short:e {\l_tmpa_tl}}
					}
					\clist_put_right:Nx \l_tmpa_clist {\seq_item:Nn \g_fefudoc_pct_author_employment_seq {\int_use:N \l_tmpa_int}}
					\clist_use:Nn \l_tmpa_clist {,~}\par
					\int_incr:N \l_tmpa_int
				}
				\tl_set:Nx \l_tmpa_tl {\seq_item:Nn \g_fefudoc_pct_author_affiliation_seq {1}}
				\regex_replace_once:nnNF {^([^\(]*)\(([\w\-А-Яа-я]+)\)$} {\c{textit}{\1}\ \(\2\)} \l_tmpa_tl {
					\ClassWarning{details/workbook1}{Unrecognized~author~affiliation~pattern}
				}
				\tl_use:N \l_tmpa_tl\par
			}{
				\int_set:Nn \l_tmpa_int {1}
				\int_set:Nn \l_tmpb_int {\seq_count:N \g_fefudoc_pct_author_name_seq}
				\int_do_while:nn {\l_tmpa_int <= \l_tmpb_int} {
					\textbf{\seq_item:Nn \g_fefudoc_pct_author_name_seq {\int_use:N \l_tmpa_int}}~---~
					\clist_clear:N \l_tmpa_clist
					\tl_set:Ne \l_tmpa_tl {\seq_item:Nn \g_fefudoc_pct_author_degree_seq {\int_use:N \l_tmpa_int}}
					\tl_if_empty:NF \l_tmpa_tl {
						\clist_put_right:Ne \l_tmpa_clist {\fefudoc_abbreviate_degree_short:e {\l_tmpa_tl}}
					}
					\clist_put_right:Nx \l_tmpa_clist {\seq_item:Nn \g_fefudoc_pct_author_employment_seq {\int_use:N \l_tmpa_int}}
					\clist_use:Nn \l_tmpa_clist {,~}\par
					\tl_set:Nx \l_tmpa_tl {\seq_item:Nn \g_fefudoc_pct_author_affiliation_seq {\int_use:N \l_tmpa_int}}
					\regex_replace_once:nnNF {^([^\(]*)\(([\w\-А-Яа-я]+)\)$} {\c{textit}{\1}\ \(\2\)} \l_tmpa_tl {
						\ClassWarning{details/workbook1}{Unrecognized~author~affiliation~pattern}
					}
					\tl_use:N \l_tmpa_tl\par
					\int_incr:N \l_tmpa_int
				}
			}
		}
	\end{center}
	\clist_clear:N \l_tmpa_clist
	\seq_map_inline:Nn \g_fefudoc_pct_author_name_seq {
		\tl_set:Nn \l_tmpa_tl {##1}
		\clist_put_right:Ne \l_tmpa_clist {\fefudoc_fullname_to_lastname_initials:e {\l_tmpa_tl}}
	}
	\setlength{\parindent}{\pct@parindent}\par\textbf{\clist_use:Nn \l_tmpa_clist {,\ }}\ 
	\thetitle{}
	\tl_if_empty:NF \g_fefudoc_pct_subtitle_tl {:~\tl_use:N \g_fefudoc_pct_subtitle_tl}
	\tl_if_empty:NF \g_fefudoc_pct_audience_tl {
		\tl_set_eq:NN \l_tmpa_tl \g_fefudoc_pct_audience_tl
		\regex_replace_all:nnN{\ *\c{\\}\ *}{\ } \l_tmpa_tl
		:~\tl_use:N \l_tmpa_tl
	}
	\tl_if_empty:NF \g_fefudoc_pct_issuetype_tl {
		\tl_set_eq:NN \l_tmpa_tl \g_fefudoc_pct_issuetype_tl
		\regex_replace_all:nnN{.*?\c{\\}(.*)$}{\1} \l_tmpa_tl
		:~\tl_use:N \l_tmpa_tl
	}
	\ /~Политехнический~институт~ДВФУ.
	\tl_if_empty:NF \g_fefudoc_pct_issue_tl {\ --\ \tl_set:No \l_tmpa_tl \g_fefudoc_pct_issue_tl \fefudoc_abbreviate_issue:e {\l_tmpa_tl}}
	\ --\ \tl_set:No \l_tmpa_tl {\g_fefudoc_pct_location_tl :\ Изд-во\ Дальневост.\ федеральн.\ ун-та}
	\tl_use:N \l_tmpa_tl,\ \the\year{}.
	\regex_set:Nn \l_tmpa_regex {^(.*)\.$}
	\ --\tl_if_empty:NF \g_fefudoc_pct_pubformat_tl{\ \regex_replace_once:NnN \l_tmpa_regex {\1} \g_fefudoc_pct_pubformat_tl \g_fefudoc_pct_pubformat_tl.}\ [\totalpagecount*\ с.].
	\tl_if_empty:NF \g_fefudoc_pct_sysreq_tl {\ --\ Систем.\ требования:\ \regex_replace_once:NnN \l_tmpa_regex {\1} \g_fefudoc_pct_sysreq_tl \g_fefudoc_pct_sysreq_tl.}
	\tl_if_empty:NF \g_fefudoc_pct_puburl_tl {
		\regex_replace_once:NnN \l_tmpa_regex {\1} \g_fefudoc_pct_puburl_tl
		\tl_set:Ne \l_tmpa_tl {\tl_to_str:N \g_fefudoc_pct_puburl_tl}
		\regex_replace_all:nnN {(.)} {\c{allowbreak}\1} \l_tmpa_tl
		\ --\ URL:\ \special{pdf:bann<</Subtype/Link/BS<</Type/Border/W\ 0.0 /S/S>>/A<</S/URI/URI(\tl_to_str:N \g_fefudoc_pct_puburl_tl)>>>>}\l_tmpa_tl.\special{pdf:eann}
	}
	\tl_if_empty:NF \g_fefudoc_pct_pubdate_tl {\ --\ Дата\ публикации:\ \regex_replace_once:NnN \l_tmpa_regex {\1} \g_fefudoc_pct_pubdate_tl \g_fefudoc_pct_pubdate_tl.}
	\ --\ ISBN\ \tl_use:N \g_fefudoc_pct_isbn_tl.
	\ --\ Текст:\ электронный.\par
	\vspace{1em}\tl_use:N \g_fefudoc_pct_annotation_tl\par
	\seq_if_empty:NF \g_fefudoc_pct_keywords_ru_seq {\itshape Ключевые\ слова:\normalfont\ \seq_use:Nn \g_fefudoc_pct_keywords_ru_seq {,\ }}\par
	\seq_if_empty:NF \g_fefudoc_pct_keywords_en_seq {\itshape Keywords:\normalfont\ \seq_use:Nn \g_fefudoc_pct_keywords_en_seq {,\ }}\par
	\vspace*{\fill}
	\seq_if_empty:NF \g_fefudoc_pct_pub_info_seq {
		\begin{center}
			\fontsize{10pt}{13.5pt}\selectfont
			\let\oldnl\\
			\def\\{\oldnl\relax}
			\seq_use:Nn \g_fefudoc_pct_pub_info_seq {\par\vspace*{\fill}}
			\let\\\oldnl
		\end{center}
		\par\vspace*{\fill}
	}
	\fontsize{10pt}{13pt}\selectfont
	\setlength{\parindent}{\z@}
	\hspace{\fill}Защищено\ от\ копирования \\
	ISBN\ \tl_use:N \g_fefudoc_pct_isbn_tl \hspace{\fill}\copyright{}\ ФГАОУ\ ВО\ \quot{ДВФУ},\ \the\year
	\clearpage
	\normalfont\normalsize
}

\let\totalprintlists@base\totalprintlists
\renewcommand{\totalprintlists}{\@ifstar{\totalprintlists@base*{250}{2159}}{\totalprintlists@base{250}{2159}}}

\AtBeginDocument{
	\parskip\pct@parskip
	\parindent\pct@parindent
}

\ExplSyntaxOff
