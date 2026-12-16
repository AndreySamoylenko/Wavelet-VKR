\ProvidesClass{details/thesisv1}[2026/06/24 V1.0 Андрей Чусов]
\NeedsTeXFormat{LaTeX2e}

\RequirePackage{expl3}
\ExplSyntaxOn
\int_new:N \g_fefudoc_th_version_int \int_set:Nn \g_fefudoc_th_version_int {"7FFFFFFF}
\str_new:N \g_fefudoc_th_type_str
\keys_define:nn {details/thesisv1} {
	version.int_set:N = \g_fefudoc_th_version_int,
	type.choices:nn = {bachelor, master}{\str_gset:Ne \g_fefudoc_th_type_str \l_keys_choice_tl}
}

\IfFormatAtLeastTF{2022/06/01} {
	\ProcessKeyOptions[details/thesisv1]
}{
	\RequirePackage{l3keys2e}
	\ProcessKeysOptions{details/thesisv1}
}

\if_bool:N \g_fefudoc_draught_bool \PassOptionsToClass{draft}{book} \fi:

\LoadClass[oneside]{book}
\RequirePackage[russian]{babel}
\babelprovide[alph=lower, Alph=upper]{russian}
\RequirePackage[sorting=ВКР, title=Список использованных источников]{details/bibliography}
\RequirePackage[paper=a4paper]{geometry}
\RequirePackage{details/fontsv1}
\RequirePackage{details/fefudocelements}
\RequirePackage{caption}
\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{tikz}
\usetikzlibrary{calc}
\RequirePackage{pdfpages}
\RequirePackage{details/counttotal}
\RequirePackage[pdfencoding=auto, hidelinks]{hyperref}
\RequirePackage[numbered, depth=3, openlevel=1]{bookmark}
\RequirePackage{afterpage}
\RequirePackage{enumitem}
\RequirePackage{details/decode_specialty}
\RequirePackage{details/contractions}

\str_case:NnF \g_fefudoc_th_type_str {
	{bachelor}{\cs_new_eq:Nc \fefudoc_th_decodespecialty:nF {fefudoc_decode_bachelor:nF}}
	{master}{\cs_new_eq:Nc \fefudoc_th_decodespecialty:nF {fefudoc_decode_master:nF}}
}{
	\ClassError{details/thesisv1}{Unknown~type~of~thesis}
}

\skip_new:N \l_fefudoc_th_afterchapter_skip
\if_int_compare:w \g_fefudoc_th_version_int > 2
	\skip_set:Nn \l_fefudoc_th_afterchapter_skip {4em minus 1em}
\else: \if_int_compare:w \g_fefudoc_th_version_int > 1
	\skip_set:Nn \l_fefudoc_th_afterchapter_skip {3em minus 1em}
\else:
	\skip_set:Nn \l_fefudoc_th_afterchapter_skip {2em}
\fi:\fi:
\NewDocumentCommand{\chapterskip}{m}{\skip_set:Nn \l_fefudoc_th_afterchapter_skip {#1}}
\AtBeginDocument{\let\chapterskip\@notprerr}

\skip_new:N \l_fefudoc_th_aftersection_skip
\if_int_compare:w \g_fefudoc_th_version_int > 2
	\skip_set:Nn \l_fefudoc_th_aftersection_skip {1.5em plus 0.5em minus 0.4em}
\else:
	\skip_set:Nn \l_fefudoc_th_aftersection_skip {1em plus 0.5em minus 0.4em}
\fi:
\NewDocumentCommand{\sectionskip}{m}{\skip_set:Nn \l_fefudoc_th_aftersection_skip {#1}}
\AtBeginDocument{\let\sectionskip\@notprerr}

\dim_new:N \l_fefudoc_th_leftmargin_dim \dim_set:Nn \l_fefudoc_th_leftmargin_dim {3cm}
\dim_new:N \l_fefudoc_th_topmargin_dim \dim_set:Nn \l_fefudoc_th_topmargin_dim {2cm}
\dim_new:N \l_fefudoc_th_rightmargin_dim
\int_compare:nTF {0 < \g_fefudoc_th_version_int < 2} {
	\dim_set:Nn \l_fefudoc_th_rightmargin_dim {1cm}
}{
	\dim_set:Nn \l_fefudoc_th_rightmargin_dim {1.5cm}
}
\dim_new:N \l_fefudoc_th_bottommargin_dim \dim_set:Nn \l_fefudoc_th_bottommargin_dim {2cm}
\geometry{
	left = \l_fefudoc_th_leftmargin_dim,
	top = \l_fefudoc_th_topmargin_dim,
	right = \l_fefudoc_th_rightmargin_dim,
	bottom = \l_fefudoc_th_bottommargin_dim,
	footskip = 1cm,
	mag = 1000,
	a4paper
}

\int_compare:nNnTF \g_fefudoc_th_version_int < 3 {
	\def\tiny  {\fefudoc_fonts_setsize:nnnnnn{7pt}{10.5pt}{6.91pt}{10.5pt}{8.06pt}{10.5pt}}
	\def\scriptsize  {\fefudoc_fonts_setsize:nnnnnn{8pt}{12pt}{8.06pt}{12pt}{9.21pt}{12pt}}
	\def\footnotesize  {\fefudoc_fonts_setsize:nnnnnn{9pt}{13.5pt}{9.21pt}{13.5pt}{10.36pt}{13.5pt}}
	\def\small {\fefudoc_fonts_setsize:nnnnnn{12pt}{15pt}{10.36pt}{15pt}{13.81pt}{15pt}}
	\def\normalsize  {\fefudoc_fonts_setsize:nnnnnn{14pt}{21pt}{13.81pt}{21pt}{16.11pt}{21pt}}
	\def\large       {\fefudoc_fonts_setsize:nnnnnn{17.28pt}{25.92pt}{19.89pt}{25.92pt}{19.89pt}{25.92pt}}
	\def\Large       {\fefudoc_fonts_setsize:nnnnnn{14.4pt}{18pt}{13.81pt}{21pt}{16.58pt}{18pt}}
	\def\LARGE       {\fefudoc_fonts_setsize:nnnnnn{17.28pt}{22pt}{13.81pt}{21pt}{19.89pt}{22pt}}
	\def\huge        {\fefudoc_fonts_setsize:nnnnnn{20.74pt}{25pt}{13.81pt}{21pt}{23.87pt}{25pt}}
	\def\Huge        {\fefudoc_fonts_setsize:nnnnnn{24.88pt}{30pt}{13.81pt}{21pt}{28.64pt}{30pt}}
}{
	\def\tiny        {\fefudoc_fonts_setsize:nn{7pt}{10.5pt}}
	\def\scriptsize  {\fefudoc_fonts_setsize:nn{8pt}{12.0pt}}
	\def\footnotesize{\fefudoc_fonts_setsize:nn{9pt}{13.5pt}}
	\def\small       {\fefudoc_fonts_setsize:nn{12pt}{18.0pt}}
	\def\normalsize  {\fefudoc_fonts_setsize:nn{14pt}{21.0pt}}
	\def\large       {\fefudoc_fonts_setsize:nn{16pt}{24.0pt}}
	\def\Large       {\fefudoc_fonts_setsize:nn{18pt}{27.0pt}}
	\def\LARGE       {\fefudoc_fonts_setsize:nn{20pt}{30.0pt}}
	\def\huge        {\fefudoc_fonts_setsize:nn{22pt}{33.0pt}}
	\def\Huge        {\fefudoc_fonts_setsize:nn{24pt}{36.0pt}}
}

\dim_new:N \l_fefudoc_th_parindent_dim \dim_set:Nn \l_fefudoc_th_parindent_dim {1.25cm}
\skip_new:N \l_fefudoc_th_par_skip \skip_set:Nn \l_fefudoc_th_par_skip {\z@ plus 1em minus 0.5em}
\int_new:N \l_fefudoc_th_intersectionpenalty_int \int_set:Nn \l_fefudoc_th_intersectionpenalty_int{1350}

\pagestyle{empty}

\hbadness=10000

\captionsetup[figure]
{
	name={Рисунок},
	font={small},
	justification={centering},
	labelsep={endash},
	labelformat=simple,
	figurewithin=chapter
}
\captionsetup[table]
{
	name={Таблица},
	font={normal},
	justification={justified},
	labelsep={endash},
	labelformat=simple,
	tablewithin=chapter,
	singlelinecheck=false
}

\setlength{\intextsep}{3em} %distance between text and a float inside text
\setlength{\floatsep}{3em}
\if_int_compare:w \g_fefudoc_th_version_int > 2
\BeforeBeginEnvironment{figure}{\setlength{\intextsep}{2em}\setlength{\textfloatsep}{3em}\setlength{\floatsep}{4em}}
\AtEndEnvironment{figure}{\vspace{-1em}}
\fi:

\if_int_compare:w \g_fefudoc_th_version_int > 2
	\setlength\abovedisplayskip{2em}%
	\setlength\belowdisplayskip{2em}%
	\setlength\abovedisplayshortskip{2em}%
	\setlength\belowdisplayshortskip{2em}%
\fi:

\AtBeginDocument{
%algorithm2e redefinition in case it is used
	\if_cs_exist:N \algocf@captiontext
		\RenewDocumentCommand{\algocf@captiontext}{mm}{
			Алгоритм~\thealgocf{}~--~\AlCapNameFnt{}#2
		}
	\fi:
	\if_cs_exist:N \DeclareTblrTemplate
		\SetTblrStyle{caption}{halign=l}
		\DeclareTblrTemplate{caption-sep}{fefudoc/thesis}{~--~}
		\DeclareTblrTemplate{caption}{fefudoc/thesis}{
			\rightskip=0pt\spaceskip=0pt\xspaceskip=0pt
			\normalsize\normalfont
			\UseTblrTemplate{caption-tag}{default}
			\UseTblrTemplate{caption-sep}{default}
			\UseTblrTemplate{caption-text}{default}
			\par
		}
		\DeclareTblrTemplate{middlehead}{fefudoc/thesis}{
			\normalsize\normalfont Продолжение~таблицы~\thetable\par
		}
		\DeclareTblrTemplate{lasthead}{fefudoc/thesis}{
			\normalsize\normalfont Окончание~таблицы~\thetable\par
		}
		\SetTblrTemplate{firstfoot, middlefoot}{empty} {}
		\SetTblrTemplate{caption, caption-sep, middlehead, lasthead}{fefudoc/thesis}
	\fi:
}

%\counterwithout{equation}{section} % undo numbering system provided by phstyle.cls
\counterwithin{equation}{chapter}  % implement desired numbering system

\renewcommand\cfttoctitlefont{\normalfont}
\renewcommand\cftchapfont{\normalfont}
\renewcommand\cftchappagefont{\normalfont}
\setlength\cftbeforetoctitleskip{-1em}
\setlength\cftaftertoctitleskip{-1em}
\renewcommand\cftparskip{\z@}
\renewcommand{\cftchapleader}{\cftdotfill{0}}
\renewcommand{\cftsecleader}{\cftdotfill{0}}
\renewcommand{\cftsubsecleader}{\cftdotfill{0}}
\renewcommand{\cftsubsubsecleader}{\cftdotfill{0}}
\renewcommand{\cftmarktoc}{}
\setcounter{tocdepth}{1}
\cftsetindents{chapter}{\z@}{\z@}
\cftsetindents{section}{1.5em}{\z@}
\cftsetindents{subsection}{3em}{\z@}
\cftsetindents{subsubsection}{4.5em}{\z@}

\def\fps@figure{htbp}
\def\fps@table{htbp}
\setcounter{totalnumber}{5}
\setcounter{topnumber}{5}
\renewcommand{\topfraction}{.9}
\renewcommand{\textfraction}{.1}
\renewcommand{\bottomfraction}{.9}
\renewcommand{\floatpagefraction}{0.8}

\pdfstringdefDisableCommands{
	\def\XeLaTeX{XeLaTeX}
}

\cs_new_protected:Nn \fefudoc_th_remove_trailing_period_inplace:N {
	\regex_replace_once:nnN {(.*)\.$} {\1} #1
}

\newif\if@th@aftersection\@th@aftersectionfalse

\AtBeginDocument{
	\renewcommand\contentsname{\begin{center}{\Large\bfseries{}СОДЕРЖАНИЕ\vspace{\skip_use:N \l_fefudoc_th_afterchapter_skip}}\end{center}}
	\let\@toc\tableofcontents
	\addtocontents{toc}{\protect\thispagestyle{empty}}
	\addtocontents{toc}{\protect\pagestyle{empty}}
	\renewcommand\tableofcontents{
		\clearpage
		\@toc
		\thispagestyle{empty}
	}
}


\def\th@addchapter#1{
	{
		\centering\bfseries
		\if_int_compare:w \g_fefudoc_th_version_int > 1
			\fefudoc_fonts_setsize:nn{16pt}{24pt}
		\fi:
		#1\par
	}
	\nobreak\global\@nobreaktrue\@afterheading
	\parindent\l_fefudoc_th_parindent_dim
}

\bool_new:N \g_fefudoc_th_introdone_bool
\NewDocumentCommand \th@chapter {som} {
	\tl_set:Nn \l_tmpa_tl {#3}
	\regex_replace_all:nnN {"(.*)"}{«\1»} \l_tmpa_tl
	\fefudoc_th_remove_trailing_period_inplace:N \l_tmpa_tl
	\str_if_eq:eeTF{\str_foldcase:V \l_tmpa_tl}{\str_foldcase:n{введение}}{\pagestyle{plain}\bool_gset_true:N \g_fefudoc_th_introdone_bool}{}
	\clearpage
	\parindent\z@
	\IfBooleanTF{#1}{
		\tl_set:Nn \l_tmpb_tl {\text_uppercase:n{\tl_use:N \l_tmpa_tl}}
	}{
		\refstepcounter{chapter}
		\tl_set:Nn \l_tmpb_tl {\thechapter\ \text_uppercase:n{\tl_use:N \l_tmpa_tl}}
	}
	\th@addchapter{\l_tmpb_tl}
	\bool_if:NT \g_fefudoc_th_introdone_bool {
		\addcontentsline{toc}{chapter}{\l_tmpb_tl}
	}
	\@th@aftersectiontrue\everypar{\@th@aftersectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip\l_fefudoc_th_afterchapter_skip
}
\NewDocumentCommand\th@appendix {som} {
	\tl_set:Nn \l_tmpa_tl {#3}
	\regex_replace_all:nnN {"(.*)"}{«\1»} \l_tmpa_tl
	\fefudoc_th_remove_trailing_period_inplace:N \l_tmpa_tl
	\clearpage
	\parindent\z@
	\IfBooleanTF{#1}{
		\captionsetup*[figure]{figurewithin=none}
		\captionsetup*[table]{tablewithin=none}
		\setcounter{figure}{\z@}
		\setcounter{table}{\z@}
		\th@addchapter{Приложение\\\tl_use:N \l_tmpa_tl}
		\addcontentsline{toc}{chapter}{Приложение.\ \tl_use:N \l_tmpa_tl}
	}{
		\refstepcounter{appendix}
		\th@addchapter{Приложение\ \@Alph\theappendix\\\tl_use:N \l_tmpa_tl}
		\addcontentsline{toc}{chapter}{Приложение\ \@Alph\theappendix.\ \tl_use:N \l_tmpa_tl}
	}
	\@th@aftersectiontrue\everypar{\@th@aftersectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip\l_fefudoc_th_afterchapter_skip
}

\RenewDocumentCommand{\chapter}{}{\th@chapter}

\def\th@addsection#1{
	\parindent\l_fefudoc_th_parindent_dim
	\textbf{#1}
	\par\nobreak\global\@nobreaktrue
	\@afterheading
	\parindent\l_fefudoc_th_parindent_dim
}

\NewDocumentCommand{\th@section}{som}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\regex_replace_all:nnN {"(.*)"}{«\1»} \l_tmpa_tl
	\fefudoc_th_remove_trailing_period_inplace:N \l_tmpa_tl
	\par\parindent\z@
	\ifhmode\par\fi
	\addvspace{1em plus 0.5em minus 0.4em}
	\if@th@aftersection\penalty\l_fefudoc_th_intersectionpenalty_int\fi
	\IfBooleanTF{#1}{
		\addcontentsline{toc}{section}{\tl_use:N \l_tmpa_tl}
		\th@addsection{\tl_use:N \l_tmpa_tl}
	}{
		\refstepcounter{section}
		\addcontentsline{toc}{section}{\protect{\thesection}\ \tl_use:N \l_tmpa_tl}
		\th@addsection{\hbox to 1cm{\protect{\thesection}}\tl_use:N \l_tmpa_tl}
	}
	\@th@aftersectiontrue\everypar{\@th@aftersectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip\l_fefudoc_th_aftersection_skip
}
\RenewDocumentCommand{\section}{}{\th@section}

\NewDocumentCommand{\th@addsubsection}{m}{
	\parindent\l_fefudoc_th_parindent_dim\textbf{\textit{#1}}
	\par\nobreak\global\@nobreaktrue\parindent\l_fefudoc_th_parindent_dim
	\@afterheading
}

\NewDocumentCommand{\th@subsection}{som}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\regex_replace_all:nnN {"(.*)"}{«\1»} \l_tmpa_tl
	\fefudoc_th_remove_trailing_period_inplace:N \l_tmpa_tl
	\parindent\z@
	\ifhmode\par\fi
	\addvspace{1em plus 0.5em minus 0.4em}
	\if@th@aftersection\penalty\l_fefudoc_th_intersectionpenalty_int\fi
	\IfBooleanTF{#1}{
		\addcontentsline{toc}{subsection}{\tl_use:N \l_tmpa_tl}
		\th@addsubsection{\tl_use:N \l_tmpa_tl}
	}{
		\refstepcounter{subsection}
		\addcontentsline{toc}{subsection}{\protect{\thesubsection}\ \tl_use:N \l_tmpa_tl}
		\th@addsubsection{\protect{\thesubsection}.\ \tl_use:N \l_tmpa_tl}
	}
	\@th@aftersectiontrue\everypar{\@th@aftersectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip1em plus 0.5em minus 0.4em
}

\RenewDocumentCommand{\subsection}{}{\th@subsection}

\NewDocumentCommand{\th@addsubsubsection}{m}{
	\textbf{#1}
	\parindent\l_fefudoc_th_parindent_dim
	\vadjust{\nobreak\global\@nobreaktrue\@afterheading}
}

\NewDocumentCommand{\th@subsubsection}{som}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\regex_replace_all:nnN {"(.*)"}{«\1»} \l_tmpa_tl
	\tl_set_eq:NN \l_tmpb_tl \l_tmpa_tl
	\fefudoc_th_remove_trailing_period_inplace:N \l_tmpa_tl
	\parindent\z@
	\ifhmode\par\fi
	\addvspace{0.5em plus 0.5em minus 0.4em}
	\if@th@aftersection\penalty\l_fefudoc_th_intersectionpenalty_int\fi
	\IfBooleanTF{#1}{
		\addcontentsline{toc}{subsubsection}{\tl_use:N \l_tmpa_tl}
		\th@addsubsubsection{\tl_use:N \l_tmpb_tl}
	}{
		\refstepcounter{subsubsection}
		\addcontentsline{toc}{subsubsection}{\protect{\thesubsubsection}\ \tl_use:N \l_tmpa_tl}
		\th@addsubsubsection{\protect{\thesubsubsection}.\ \tl_use:N \l_tmpb_tl}
	}
	\@th@aftersectiontrue\everypar{\@th@aftersectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
}

\RenewDocumentCommand{\subsubsection}{}{\th@subsubsection}

\renewcommand\appendix{\par
	%\setcounter{chapter}{0}
	%\setcounter{section}{0}
	\newcounter{appendix}
	\committotalcounters{}
	\renewcommand{\appendixname}{}
	\gdef\thechapter{\@Alph\c@appendix}
	\renewcommand{\chapter}{\th@appendix}
}
\newcounter{itemlistctr}
\newcommand{\makenumlabel}[1]{#1.\hfill}
\newenvironment{itemlist}
{
	\normalsize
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
     %\setlength{\parskip}{\z@}
     \setlength{\partopsep}{\z@}
     \let\makelabel=\makenumlabel
    }
}
{\end{list}}

\setlist{nosep} %no space in lists
\setlength{\@fptop}{0pt}
\setlength{\@fpbot}{0pt plus 1fil}

\newenvironment{whereblock}{где~\begin{minipage}[t]{\textwidth-\widthof{где~}}}{\strut\end{minipage}\strut\vspace{1em}}

\defbibenvironment{bibliography}{\begin{itemlist}}{\end{itemlist}}{\item}
\renewcommand*{\bibfont}{\Large}

\AtBeginDocument{
	%\renewcommand\contentsname{ОГЛАВЛЕНИЕ}
	\parskip\l_fefudoc_th_par_skip
	\parindent\l_fefudoc_th_parindent_dim
}

\let\institute\Institute\let\department\Department

\cs_new_protected:Nn \fefudoc_th_makeshorttitles:nnn {
	\seq_clear:N \l_tmpa_seq
	\tl_set:Ne \l_tmpa_tl {#3}
	\tl_if_empty:NF \l_tmpa_tl {\seq_put_right:Ne \l_tmpa_seq {\fefudoc_abbreviate_employment:e {\l_tmpa_tl}}}
	\tl_set:Ne \l_tmpa_tl {#1}
	\tl_if_empty:NF \l_tmpa_tl {\seq_put_right:Ne \l_tmpa_seq {\fefudoc_abbreviate_degree_short:e {\l_tmpa_tl}}}
	\tl_set:Ne \l_tmpa_tl {#2}
	\tl_if_empty:NF \l_tmpa_tl {\seq_put_right:NV \l_tmpa_seq {\fefudoc_abbreviate_rank_short:e {\l_tmpa_tl}}}
	\seq_use:Nn \l_tmpa_seq {,~}
}

\cs_new_protected:Nn \fefudoc_th_makelongtitles:nnn {
	\seq_clear:N \l_tmpa_seq
	\tl_set:Nx \l_tmpa_tl {#3}
	\tl_if_empty:NF \l_tmpa_tl {\seq_put_right:Ne \l_tmpa_seq {\fefudoc_abbreviate_employment:e {\l_tmpa_tl}}}
	\tl_set:Nx \l_tmpa_tl {#1}
	\tl_if_empty:NF \l_tmpa_tl {\seq_put_right:Ne \l_tmpa_seq {\fefudoc_abbreviate_degree_long:e {\l_tmpa_tl}}}
	\tl_set:Nx \l_tmpa_tl {#2}
	\tl_if_empty:NF \l_tmpa_tl {\seq_put_right:NV \l_tmpa_seq {\fefudoc_abbreviate_rank_long:e {\l_tmpa_tl}}}
	\seq_use:Nn \l_tmpa_seq {,~}
}

\str_gclear_new:N \g_fefudoc_th_author_str
\str_gclear_new:N \g_fefudoc_th_group_str
\NewDocumentCommand{\thetitle}{}{\@title}
\RenewDocumentCommand{\author}{mm} {
	\str_gset:Ne \g_fefudoc_th_group_str {#1}
	\str_gset:Ne \g_fefudoc_th_author_str {#2}
}
\str_gclear_new:N \g_fefudoc_th_location_str
\NewDocumentCommand{\location}{m}{
	\str_gset:Ne \g_fefudoc_th_location_str {#1}
}
\tl_gclear_new:N \g_fefudoc_th_sprecialtycode_tl
\tl_gclear_new:N \g_fefudoc_th_sprecialtydescription_tl
\NewDocumentCommand{\@specialtycode}{}{\tl_use:N \g_fefudoc_th_sprecialtycode_tl}
\NewDocumentCommand{\@specialtydescription}{}{\tl_use:N \g_fefudoc_th_sprecialtydescription_tl}
\NewDocumentCommand{\specialty}{mo}{
	\tl_set:Nn \g_fefudoc_th_sprecialtycode_tl {#1}
	\IfValueTF{#2}{
		\tl_set:Nn \g_fefudoc_th_sprecialtydescription_tl {#2}
	}{
		\tl_set:Ne \g_fefudoc_th_sprecialtydescription_tl {
			\fefudoc_th_decodespecialty:nF  {#1} {
				\todo{НЕИЗВЕСТНАЯ\ СПЕЦИАЛЬНОСТЬ\ #1}
			}
		}
	}
}
\str_gclear_new:N \g_fefudoc_th_profile_str
\NewDocumentCommand{\profile}{m} {\str_gset:Ne \g_fefudoc_th_profile_str {#1}}

\int_compare:nTF {0 < \g_fefudoc_th_version_int < 2} {
	\str_case:Nn \g_fefudoc_th_type_str {
		{bachelor}{
			\tl_set:Nn \l_tmpa_tl{БАКАЛАВРСКАЯ~РАБОТА}
			\tl_set:Nn \l_tmpb_tl{бакалавров}
		}
		{master} {
			\tl_set:Nn \l_tmpa_tl{МАГИСТЕРСКАЯ~ДИССЕРТАЦИЯ}
			\tl_set:Nn \l_tmpb_tl{магистров}
		}
	}
	\cs_new_protected:Nn \fefudoc_th_frontpage: {
		\@topblock
		\vspace{3em}
		\begin{center}
		\str_use:N \g_fefudoc_th_author_str \\
		\vspace{3em}
		\MakeUppercase{\@title} \\
		\vspace{2em}
		\textbf{ВЫПУСКНАЯ~КВАЛИФИКАЦИОННАЯ~РАБОТА} \\
		\textit{\tl_use:N \l_tmpa_tl} \\
		\vspace{1em}
		по~образовательной~программе~подготовки~\l_tmpb_tl \\
		по~направлению~подготовки \\
		\@specialtycode{}\ \@specialtydescription{} \\
		Профиль\ «\g_fefudoc_th_profile_str» \\
		\vspace*{\fill}
		\g_fefudoc_th_location_str \\
		\the\year \\
		\end{center}
		\pagebreak
		\normalsize
	}
}{
	\str_case:Nn \g_fefudoc_th_type_str {
		{bachelor}{
			\tl_set:Nn \l_tmpa_tl{бакалаврская~работа}
		}
		{master} {
			\tl_set:Nn \l_tmpa_tl{магистерская~диссертация}
		}
	}
	\cs_new_protected:Nn \fefudoc_th_frontpage: {
		\@topblock
		\vspace{3em}
		\begin{center}
		\str_use:N \g_fefudoc_th_author_str \\
		\vspace{3em}
		\textbf{ВЫПУСКНАЯ~КВАЛИФИКАЦИОННАЯ~РАБОТА} \\
		\tl_use:N \l_tmpa_tl \\
		\vspace{2em}
		\textbf{\MakeUppercase{\@title}} \\
		\vspace{1em}
		по~направлению~подготовки \\
		\@specialtycode{}\ \@specialtydescription{} \\
		Профиль\ «\g_fefudoc_th_profile_str» \\
		\vspace*{\fill}
		\g_fefudoc_th_location_str \\
		\the\year \\
		\end{center}
		\pagebreak
		\normalsize
	}
}

\str_gclear_new:N \g_fefudoc_th_exportcontrolfullname_str
\str_gclear_new:N \g_fefudoc_th_exportcontroldegree_str
\str_gclear_new:N \g_fefudoc_th_exportcontrolrank_str
\str_gclear_new:N \g_fefudoc_th_exportcontrolemployment_str
\NewDocumentCommand{\exportcontrol}{mmmm} {
	\str_gset:Ne \g_fefudoc_th_exportcontroldegree_str     {#1}
	\str_gset:Ne \g_fefudoc_th_exportcontrolrank_str       {#2}
	\str_gset:Ne \g_fefudoc_th_exportcontrolemployment_str {#3}
	\str_gset:Ne \g_fefudoc_th_exportcontrolfullname_str   {#4}
}

\str_gclear_new:N \g_fefudoc_th_tutorfullname_str
\str_gclear_new:N \g_fefudoc_th_tutordegree_str
\str_gclear_new:N \g_fefudoc_th_tutorrank_str
\str_gclear_new:N \g_fefudoc_th_tutoremployment_str
\NewDocumentCommand{\tutor}{mmmm} {
	\str_gset:Ne \g_fefudoc_th_tutordegree_str {#1}
	\str_gset:Ne \g_fefudoc_th_tutorrank_str {#2}
	\str_gset:Ne \g_fefudoc_th_tutoremployment_str {#3}
	\str_gset:Ne \g_fefudoc_th_tutorfullname_str {#4}
}
\str_gclear_new:N \g_fefudoc_th_reviewerfullname_str
\str_gclear_new:N \g_fefudoc_th_reviewerdegree_str
\str_gclear_new:N \g_fefudoc_th_reviewerrank_str
\str_gclear_new:N \g_fefudoc_th_revieweremployment_str
\bool_new:N \g_fefudoc_th_reviewergiven_bool
\NewDocumentCommand{\reviewer}{mmmm} {
	\str_gset:Ne \g_fefudoc_th_reviewerdegree_str {#1}
	\str_gset:Ne \g_fefudoc_th_reviewerrank_str {#2}
	\str_gset:Ne \g_fefudoc_th_revieweremployment_str {#3}
	\str_gset:Ne \g_fefudoc_th_reviewerfullname_str {#4}
	\bool_gset_true:N \g_fefudoc_th_reviewergiven_bool
}
\str_gclear_new:N \g_fefudoc_th_normcontrolfullname_str
\str_gclear_new:N \g_fefudoc_th_normcontroldegree_str
\str_gclear_new:N \g_fefudoc_th_normcontrolrank_str
\str_gclear_new:N \g_fefudoc_th_normcontrolemployment_str
\bool_new:N \g_fefudoc_th_normcontrolgiven_bool
\NewDocumentCommand{\normcontrol}{mmmm} {
	\str_gset:Ne \g_fefudoc_th_normcontroldegree_str {#1}
	\str_gset:Ne \g_fefudoc_th_normcontrolrank_str {#2}
	\str_gset:Ne \g_fefudoc_th_normcontrolemployment_str {#3}
	\str_gset:Ne \g_fefudoc_th_normcontrolfullname_str {#4}
	\bool_gset_true:N \g_fefudoc_th_normcontrolgiven_bool
}
\str_gclear_new:N \g_fefudoc_th_secretaryfullname_str
\str_gclear_new:N \g_fefudoc_th_secretarydegree_str
\str_gclear_new:N \g_fefudoc_th_secretaryrank_str
\str_gclear_new:N \g_fefudoc_th_secretaryemployment_str
\NewDocumentCommand{\secretary}{mmmm} {
	\str_gset:Ne \g_fefudoc_th_secretarydegree_str {#1}
	\str_gset:Ne \g_fefudoc_th_secretaryrank_str {#2}
	\str_gset:Ne \g_fefudoc_th_secretaryemployment_str {#3}
	\str_gset:Ne \g_fefudoc_th_secretaryfullname_str {#4}
}
\str_gclear_new:N \g_fefudoc_th_superintendentfullname_str
\str_gclear_new:N \g_fefudoc_th_superintendentdegree_str
\str_gclear_new:N \g_fefudoc_th_superintendentrank_str
\str_gclear_new:N \g_fefudoc_th_superintendentemployment_str
\NewDocumentCommand{\superintendent}{mmmm} {
	\str_gset:Ne \g_fefudoc_th_superintendentdegree_str {#1}
	\str_gset:Ne \g_fefudoc_th_superintendentrank_str {#2}
	\str_gset:Ne \g_fefudoc_th_superintendentemployment_str {#3}
	\str_gset:Ne \g_fefudoc_th_superintendentfullname_str {#4}
}

\cs_new_protected:Nn \fefudoc_th_signaturepage: {
	\afterpage{
		\newgeometry{
			left = \l_fefudoc_th_rightmargin_dim,
			right = \l_fefudoc_th_leftmargin_dim
		}

		% material for this page
		\setcounter{page}{1}
		\setlength{\parindent}{0pt}
		\fontsize{12pt}{13.5pt}\selectfont
		\begin{minipage}[t]{8cm}
			В\ материалах\ данной\ выпускной\ квалификационной\ работы\ не\ содержатся\ сведения,\ составляющие\ государственную\ тайну,\ и\ сведения,\ подлежащие\ экспортному\ контролю\par
			\vspace{1em}
			Уполномоченный\ по\ экспортному\ контролю\par
			\vspace{1em}
			\addunderlinedrow[0.75cm]{\underlinedrow[3cm]{}[\itshape подпись] & \underlinedrow[X]{\fefudoc_fullname_to_initials_lastname:V \g_fefudoc_th_exportcontrolfullname_str}[\itshape И.\ О.\ Фамилия]}
			\vspace{1em}
			\addunderlinedrow[\p@]{« & \underlinedrow[1.3cm]{} & » & \underlinedrow[X]{} & 20 & \underlinedrow[1cm]{} & г.}
		\end{minipage}
		\hfill
		\tl_new:N \l_fefudoc_th_tutorregalia
		\tl_set:Ne \l_fefudoc_th_tutorregalia {\fefudoc_th_makeshorttitles:nnn{}{\g_fefudoc_th_tutorrank_str}{\g_fefudoc_th_tutoremployment_str}}
		\tl_new:N \l_fefudoc_th_superintendentregalia
		\tl_set:Ne \l_fefudoc_th_superintendentregalia {\fefudoc_th_makelongtitles:nnn{\g_fefudoc_th_superintendentdegree_str}{\g_fefudoc_th_superintendentrank_str}{}}
		\hbox_set:Nn \l_tmpa_box {Руководитель\ ВКР \l_fefudoc_th_tutorregalia}
		\hbox_set:Nn \l_tmpb_box {\l_fefudoc_th_superintendentregalia}
		\dim_set:Nn \l_tmpa_dim {
			\dim_max:nn
				{8cm}
				{\dim_max:nn
					{\box_wd:N \l_tmpa_box}
					{\box_wd:N \l_tmpb_box}
				}
		}
		\if_bool:N \g_fefudoc_th_reviewergiven_bool
			\tl_new:N \l_fefudoc_th_reviewerregalia
			\tl_set:Nn \l_fefudoc_th_reviewerregalia {\fefudoc_abbreviate_rank_short:V \g_fefudoc_th_reviewerrank_str}
			\hbox_set:Nn \l_tmpa_box {Назначен\ рецензент\ \l_fefudoc_th_reviewerregalia}
			\dim_set:Nn \l_tmpb_dim {\box_wd:N \l_tmpa_box}
			\dim_compare:nNnT {\l_tmpa_dim} < {\l_tmpb_dim} {\dim_set:Nn \l_tmpa_dim {\l_tmpb_dim}}
		\fi:

		\begin{minipage}[t]{\l_tmpa_dim}
			\addunderlinedrow[\p@]{Автор\ работы & \underlinedrow[X]{}[\itshape подпись]}
			\vspace{6pt}
			\addunderlinedrow[\p@]{группа & \underlinedrow[X]{\g_fefudoc_th_group_str}}
			\vspace{1em}
			\addunderlinedrow[\p@]{« & \underlinedrow[1.3cm]{} & » & \underlinedrow[X]{} & 20 & \underlinedrow[1cm]{} & г.}
			\vspace{2em}
			\addunderlinedrow[\p@]{Руководитель\ ВКР & \underlinedrow[X]{\l_fefudoc_th_tutorregalia}[\itshape должность,\ учёное\ звание]}
			\vspace{6pt}
			\addunderlinedrow{\underlinedrow[3cm]{}[\itshape подпись] & \widerow{0.75cm}{} & \underlinedrow[X]{\fefudoc_fullname_to_initials_lastname:V \g_fefudoc_th_tutorfullname_str}[\itshape И.\ О.\ Фамилия]}
			\vspace{6pt}
			\addunderlinedrow[\p@]{« & \underlinedrow[1.3cm]{} & » & \underlinedrow[X]{} & 20 & \underlinedrow[1cm]{} & г.}
			\bool_if:NT \g_fefudoc_th_normcontrolgiven_bool {
				\vspace{2em}
				Консультант\ по\ нормоконтролю\par
				\vspace{6pt}
				\addunderlinedrow{\underlinedrow[3cm]{}[\itshape подпись] & \widerow{0.75cm}{} & \underlinedrow[X]{\fefudoc_fullname_to_initials_lastname:V \g_fefudoc_th_normcontrolfullname_str}[\itshape И.\ О.\ Фамилия]}
				\vspace{6pt}
				\addunderlinedrow[\p@]{« & \underlinedrow[1.3cm]{} & » & \underlinedrow[X]{} & 20 & \underlinedrow[1cm]{} & г.}
			}
			\bool_if:NT \g_fefudoc_th_reviewergiven_bool {
				\vspace{2em}
				\addunderlinedrow[\p@]{Назначен\ рецензент & \underlinedrow[X]{\l_fefudoc_th_reviewerregalia}[\itshape учёное\ звание]}
				\vspace{6pt}
				\addunderlinedrow{\underlinedrow[X]{\g_fefudoc_th_reviewerfullname_str}[фамилия,\ имя,\ отчество]}
				\vspace{6pt}
				\addunderlinedrow[\p@]{« & \underlinedrow[1.3cm]{} & » & \underlinedrow[X]{} & 20 & \underlinedrow[1cm]{} & г.}
			}
		\end{minipage}\par
		\vspace{3cm}

		\begin{minipage}[b]{8cm}
			Защищена\ в\ ГЭК\ с\ оценкой\par
			\vspace{1em}
			\addunderlinedrow{\underlinedrow[X]{}}
			\vspace{1em}
			Секретарь\ ГЭК\par
			\addunderlinedrow{\underlinedrow[3cm]{}[\itshape подпись] & \widerow{0.75cm}{} & \underlinedrow[X]{\fefudoc_fullname_to_initials_lastname:V \g_fefudoc_th_secretaryfullname_str}[\itshape И.\ О.\ Фамилия]}
			\vspace{1em}
			\addunderlinedrow[\p@]{« & \underlinedrow[1.3cm]{} & » & \underlinedrow[X]{} & 20 & \underlinedrow[1cm]{} & г.}
		\end{minipage}
		\hfill
		\begin{minipage}[b]{\l_tmpa_dim}
			\textbf{«Допустить\ к\ защите»}\par
			\vspace{1em}
			\text_titlecase_first:n {\g_fefudoc_th_superintendentemployment_str}\par
			\vspace{1em}
			\addunderlinedrow{\underlinedrow[X]{\l_fefudoc_th_superintendentregalia}[\itshape учёная\ степень,\ звание]}
			\vspace{6pt}
			\addunderlinedrow{\underlinedrow[3cm]{}[\itshape подпись] & \widerow{0.75cm}{} & \underlinedrow[X]{\fefudoc_fullname_to_initials_lastname:V \g_fefudoc_th_superintendentfullname_str}[\itshape И.\ О.\ Фамилия]}
			\vspace{1em}
			\addunderlinedrow[\p@]{« & \underlinedrow[1.3cm]{} & » & \underlinedrow[X]{} & 20 & \underlinedrow[1cm]{} & г.}
		\end{minipage}

		\clearpage
		\restoregeometry
	}
	\normalsize
	\pagebreak
}

\NewDocumentCommand{\frontpage}{}{\tl_use:N \fefudoc_th_frontpage:}
\NewDocumentCommand{\signaturepage}{}{\tl_use:N \fefudoc_th_signaturepage:}
\NewDocumentCommand{\includeassignmentpdf}{m} {\includepdf[pages=-]{#1}}
\NewDocumentCommand{\includeplanpdf}{m} {\includepdf[pages=-]{#1}}

\ExplSyntaxOff

