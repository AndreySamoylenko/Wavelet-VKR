\ProvidesClass{details/workbook}[2026/07/25 v1.3 Андрей Чусов]
\NeedsTeXFormat{LaTeX2e}
\RequirePackage{expl3}

\ExplSyntaxOn
\int_zero_new:N \g_fefudoc_wb_version_int
\str_new:N \g_fefudoc_wb_print_str \str_gset:Nn \g_fefudoc_wb_print_str {oneside}
\keys_define:nn {details/workbook} {
	version.int_set:N = \g_fefudoc_wb_version_int,
	print.choices:nn = {oneside, twoside} {
		\str_gset_eq:NN \g_fefudoc_wb_print_str \l_keys_choice_str
	}
}

\IfFormatAtLeastTF {2022/06/01} {
	\ProcessKeyOptions[details/workbook]
}{
	\RequirePackage{l3keys2e}
	\ProcessKeysOptions{details/workbook}
}

\bool_if:NT \g_fefudoc_draught_bool {
	\PassOptionsToClass{draft}{book}
}

\char_set_catcode_space:n {`\ }
\msg_new:nnnn {details/workbook} {msg_multiple_author_list} {Список авторов указан более одного раза.} {Список авторов должен быть указан лишь раз.}
\msg_new:nnnn {details/workbook} {msg_multiple_reviewer_list} {Список рецензентов указан более одного раза.} {Список рецензентов должен быть указан лишь раз.}
\msg_new:nnnn {details/workbook} {msg_unsupported_keyword_language} {Неподдерживаемый язык ключевых слов.} {Опциональный параметр директивы \keywords может принимать только значения 'ru' для русского языка (по умолчанию) и 'en' для английского языка. Указан же параметр #1.}
\msg_new:nnnn {details/workbook} {msg_unrecognized_affiliation} {Не распознана аффилиация.} {Аффилиация должна быть указана в формате "Организация (Город)" или "Организация, Город".}
\char_set_catcode_ignore:n {`\ }

\LoadClass[\g_fefudoc_wb_print_str] {book}

\RequirePackage[russian]{babel}
\babelprovide[alph=lower, Alph=upper]{russian}
\int_compare:nNnTF \g_fefudoc_wb_version_int = 1 {
	\RequirePackage[sorting=ВКР]{details/bibliography}
	\DeclarePrintbibliographyDefaults{title=Список~библиографических~источников}
	\DeclareNameAlias{author}{family-given}
	\DeclareFieldFormat{title}{#1}
	\DeclareFieldFormat{subtitle}{#1}
	\DeclareBibliographyDriver{standard}
	{
		\printfield{title}
		\newunit
		\printfield{subtitle}
		\newunit\newblock
		\printfield{type}
		\newunit\newblock
		\printlist{organization}
		\newunit
		\printfield{month}, \printfield{year}
		\finentry
	}
}{
	\RequirePackage[title=Список~библиографических~источников]{details/bibliography}
}
\RequirePackage{geometry}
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

\dim_new:N \l_fefudoc_wb_tinyfontsize_dim \dim_set:Nn \l_fefudoc_wb_tinyfontsize_dim {7pt}
\dim_new:N \l_fefudoc_wb_scriptfontsize_dim \dim_set:Nn \l_fefudoc_wb_scriptfontsize_dim {8pt}
\dim_new:N \l_fefudoc_wb_footnotefontsize_dim \dim_set:Nn \l_fefudoc_wb_footnotefontsize_dim {9pt}
\dim_new:N \l_fefudoc_wb_smallfontsize_dim \dim_set:Nn \l_fefudoc_wb_smallfontsize_dim {11pt}
\dim_new:N \l_fefudoc_wb_normalfontsize_dim \dim_set:Nn \l_fefudoc_wb_normalfontsize_dim {12pt}
\dim_new:N \l_fefudoc_wb_largefontsize_dim \dim_set:Nn \l_fefudoc_wb_largefontsize_dim {14pt}
\dim_new:N \l_fefudoc_wb_Largefontsize_dim \dim_set:Nn \l_fefudoc_wb_Largefontsize_dim {16pt}
\dim_new:N \l_fefudoc_wb_LARGEfontsize_dim \dim_set:Nn \l_fefudoc_wb_LARGEfontsize_dim {17.28pt}
\dim_new:N \l_fefudoc_wb_hugefontsize_dim \dim_set:Nn \l_fefudoc_wb_hugefontsize_dim {20pt}
\dim_new:N \l_fefudoc_wb_Hugefontsize_dim \dim_set:Nn \l_fefudoc_wb_Hugefontsize_dim {22pt}

\int_compare:nNnTF \g_fefudoc_wb_version_int < 3 {
	\def\tiny  {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_tinyfontsize_dim}{1.2\l_fefudoc_wb_tinyfontsize_dim}{6.91pt}{8.4pt}{8.06pt}{8.4pt}}
	\def\scriptsize  {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_scriptfontsize_dim}{1.2\l_fefudoc_wb_scriptfontsize_dim}{8.06pt}{9.6pt}{9.21pt}{9.6pt}}
	\def\footnotesize  {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_footnotefontsize_dim}{1.2\l_fefudoc_wb_footnotefontsize_dim}{9.21pt}{10.8pt}{10.36pt}{10.8pt}}
	\def\small {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_smallfontsize_dim}{1.2\l_fefudoc_wb_smallfontsize_dim}{10.36pt}{13.2pt}{12.66pt}{13.2pt}}
	\def\normalsize  {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_normalfontsize_dim}{1.2\l_fefudoc_wb_normalfontsize_dim}{11.51pt}{14.4pt}{13.81pt}{14.4pt}}
	\def\large       {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_largefontsize_dim}{1.2\l_fefudoc_wb_largefontsize_dim}{13.81pt}{16.8pt}{16.115pt}{16.8pt}}
	\def\Large       {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_Largefontsize_dim}{1.2\l_fefudoc_wb_Largefontsize_dim}{16.11pt}{19.2pt}{18.42pt}{19.2pt}}
	\def\LARGE       {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_LARGEfontsize_dim}{1.25\l_fefudoc_wb_LARGEfontsize_dim}{18.42pt}{21.6pt}{19.89pt}{21.6pt}}
	\def\huge        {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_hugefontsize_dim}{1.2\l_fefudoc_wb_hugefontsize_dim}{19.89pt}{24pt}{23.03pt}{24pt}}
	\def\Huge        {\fefudoc_fonts_setsize:nnnnnn{\l_fefudoc_wb_Hugefontsize_dim}{1.2\l_fefudoc_wb_Hugefontsize_dim}{23.02pt}{26.4pt}{25.32pt}{26.4pt}}
}{
	\def\tiny        {\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_tinyfontsize_dim}{1.2\l_fefudoc_wb_tinyfontsize_dim}}
	\def\scriptsize  {\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_scriptfontsize_dim}{1.2\l_fefudoc_wb_scriptfontsize_dim}}
	\def\footnotesize{\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_footnotefontsize_dim}{1.2\l_fefudoc_wb_footnotefontsize_dim}}
	\def\small       {\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_smallfontsize_dim}{1.2\l_fefudoc_wb_smallfontsize_dim}}
	\def\normalsize  {\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_normalfontsize_dim}{1.2\l_fefudoc_wb_normalfontsize_dim}}
	\def\large       {\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_largefontsize_dim}{1.2\l_fefudoc_wb_largefontsize_dim}}
	\def\Large       {\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_Largefontsize_dim}{1.2\l_fefudoc_wb_Largefontsize_dim}}
	\def\LARGE       {\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_LARGEfontsize_dim}{1.25\l_fefudoc_wb_LARGEfontsize_dim}}
	\def\huge        {\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_hugefontsize_dim}{1.2\l_fefudoc_wb_hugefontsize_dim}}
	\def\Huge        {\fefudoc_fonts_setsize:nn{\l_fefudoc_wb_Hugefontsize_dim}{1.2\l_fefudoc_wb_Hugefontsize_dim}}
}

\newdimen\titlefontsize\titlefontsize\l_fefudoc_wb_LARGEfontsize_dim
\newdimen\issuefontsize\issuefontsize\l_fefudoc_wb_largefontsize_dim
\newdimen\issuetypefontsize\issuetypefontsize\l_fefudoc_wb_largefontsize_dim
\newdimen\recommendationfontsize\recommendationfontsize\l_fefudoc_wb_normalfontsize_dim

\cs_new_protected:Nn \__fefudoc_wb_titlefontsize: {\fefudoc_fonts_setsize:nn {\titlefontsize} {1.2\titlefontsize}}
\cs_new_protected:Nn \__fefudoc_wb_issuefontsize: {\fefudoc_fonts_setsize:nn {\issuefontsize} {1.2\issuefontsize}}
\cs_new_protected:Nn \__fefudoc_wb_issuetypefontsize: {\fefudoc_fonts_setsize:nn {\issuetypefontsize} {1.2\issuetypefontsize}}
\cs_new_protected:Nn \__fefudoc_wb_recommendationfontsize: {\fefudoc_fonts_setsize:nn {\recommendationfontsize} {1.2\recommendationfontsize}}

\newdimen\wb@parindent\wb@parindent1.25cm
\newskip\wb@parskip\wb@parskip\z@ plus1em minus 0.1em
\newcount\wb@secsecvpenalty\wb@secsecvpenalty\@highpenalty

\pagestyle{empty}

\hbadness=10000

\captionsetup[figure]
{
	name={Рис},
	font={small},
	justification={centering},
	labelsep={period},
	labelformat=simple,
	figurewithin=chapter
}
\DeclareCaptionLabelFormat{fefudoc/workbook/table}{\hspace*{\fill}#1~#2}
\DeclareCaptionFormat{fefudoc/workbook/table}{ %unused: align table labels with the factual caption right margins
	\hcoffin_set:Nn \l_tmpa_coffin {\small\normalfont#1}
	\hcoffin_set:Nn \l_tmpb_coffin {\small\bfseries#3}
	\dim_set:Nn \l_tmpa_dim {\coffin_wd:N \l_tmpb_coffin}
	\dim_compare:nNnT {\l_tmpa_dim} > {\linewidth} {
		\vcoffin_set:Nnn \l_tmpb_coffin {\linewidth} {\centering\bfseries#3}
		\dim_set:Nn \l_tmpa_dim {\linewidth}
	}
	\coffin_join:NnnNnnnn \l_tmpa_coffin {r}{b} \l_tmpb_coffin {r}{t} \z@ {-1ex}
	\coffin_typeset:Nnnnn \l_tmpa_coffin {l}{t} \z@ \z@
}

\captionsetup[table]
{
	name={Таблица},
	textfont={small, bf},
	labelfont=small,
	labelformat=fefudoc/workbook/table,
	labelsep={newline},
	justification={centering},
	%format={fefudoc/workbook/table},
	tablewithin=chapter,
	singlelinecheck=false
}

\int_compare:nNnT\g_fefudoc_wb_version_int > 2 {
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
		\DeclareTblrTemplate{caption-tag}{fefudoc/workbook} {
			\small\normalfont\UseTblrTemplate{caption-tag}{normal}
		}
		\DeclareTblrTemplate{caption-sep}{fefudoc/workbook} {\par}
		\DeclareTblrTemplate{caption-text}{fefudoc/workbook} {
			\small\bfseries\UseTblrTemplate{caption-text}{normal}
		}
		\DeclareTblrTemplate{caption-base}{fefudoc/workbook}{
			\raggedleft\UseTblrTemplate{caption-tag}{fefudoc/workbook}
			\UseTblrTemplate{caption-sep}{fefudoc/workbook}
			\centering\UseTblrTemplate{caption-text}{fefudoc/workbook}
		}
		\DeclareTblrTemplate{caption}{fefudoc/workbook}{
			\centering\UseTblrTemplate{caption-base}{fefudoc/workbook}\par
		}
		\DeclareTblrTemplate{conthead-text}{fefudoc/workbook}{(продолжение)}
		\DeclareTblrTemplate{middlehead}{fefudoc/workbook}{
			\centering\UseTblrTemplate{caption-base}{fefudoc/workbook}
			\UseTblrTemplate{conthead-pre}{default}
			\itshape\UseTblrTemplate{conthead-text}{fefudoc/workbook}\normalfont\par
		}
		\DeclareTblrTemplate{lasthead}{fefudoc/workbook}{
			\centering\UseTblrTemplate{caption-base}{fefudoc/workbook}
			\UseTblrTemplate{conthead-pre}{default}
			\itshape(окончание)\normalfont\par
		}
		\DeclareTblrTemplate{firstfoot, middlefoot}{fefudoc/workbook} {}
		\SetTblrTemplate{caption-tag, caption-sep, caption-text, caption, middlehead, lasthead, firstfoot, middlefoot, conthead-text}{fefudoc/workbook}
	\fi:
}

%\counterwithout{equation}{section} % undo numbering system provided by phstyle.cls
\counterwithin{equation}{chapter}  % implement desired numbering system

\renewcommand\cfttoctitlefont{\normalfont\normalsize}
\renewcommand\cftchapfont{\normalfont\normalsize}
\renewcommand\cftchappagefont{\normalfont\normalsize}
\renewcommand\cftsecpagefont{\normalfont\normalsize}
\renewcommand\cftsecfont{\normalfont\normalsize}
\setlength\cftbeforetoctitleskip{-1em}
\setlength\cftaftertoctitleskip{-1em}
\setlength\cftbeforechapskip{-1ex}
\setlength\cftbeforesecskip{-1ex}
\renewcommand\cftparskip{6pt}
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

\cs_new_protected:Nn \fefudoc_wb_remove_trailing_period:N {
	\regex_replace_once:nnN {(.*)\.$} {\1} #1
}

\cs_new_protected:Nn \fefudoc_wb_correct_quoting:N {\regex_replace_all:nnN {"([^"]*?)"}{«\1»} #1}

\newif\if@wb@aftersection\@wb@aftersectionfalse

\def\wb@addchapter#1{
	{\centering\bfseries#1\par}
	\parindent\wb@parindent
	\nobreak\global\@nobreaktrue\clubpenalty\@M
}

\NewDocumentCommand{\wb@chapter}{som} {
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_wb_remove_trailing_period:N \l_tmpa_tl
	\fefudoc_wb_correct_quoting:N \l_tmpa_tl
	\str_if_eq:eeTF{\str_foldcase:V \l_tmpa_tl}{\str_foldcase:n{введение}}{\pagestyle{plain}}{
		\str_if_eq:eeT{\str_foldcase:V \l_tmpa_tl}{\str_foldcase:n{предисловие}}{\pagestyle{plain}}}
	\clearpage
	\parindent\z@
	\IfBooleanTF{#1}{
		\tl_set:Nx \l_tmpb_tl {\text_uppercase:n{\tl_use:N \l_tmpa_tl}}
	}{
		\refstepcounter{chapter}
		\tl_set:Nx \l_tmpb_tl {Глава\ \protect{\thechapter}.\ \text_uppercase:n{\tl_use:N \l_tmpa_tl}}
	}
	\wb@addchapter{\tl_use:N \l_tmpb_tl}
	\addcontentsline{toc}{chapter}{\tl_use:N \l_tmpb_tl}
	\@wb@aftersectiontrue\everypar{\@wb@aftersectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip1ex plus 0.5ex minus 0.2ex
}

\NewDocumentCommand{\wb@appendix}{som} {
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_wb_remove_trailing_period:N \l_tmpa_tl
	\fefudoc_wb_correct_quoting:N \l_tmpa_tl
	\clearpage
	\parindent\z@
	\IfBooleanTF{#1}{
		\captionsetup*[figure]{figurewithin=none}
		\captionsetup*[table]{tablewithin=none}
		\setcounter{figure}{\z@}
		\setcounter{table}{\z@}
		\wb@addchapter{Приложение\\\tl_use:N \l_tmpa_tl}
		\addcontentsline{toc}{chapter}{Приложение.\ \tl_use:N \l_tmpa_tl}
	}{
		\refstepcounter{appendix}
		\wb@addchapter{Приложение\ \protect{\@Alph\theappendix}\\\tl_use:N \l_tmpa_tl}
		\addcontentsline{toc}{chapter}{Приложение\ \protect{\@Alph\theappendix}.\ \tl_use:N \l_tmpa_tl}
	}
	\@wb@aftersectiontrue\everypar{\@wb@aftersectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip1ex plus 0.5ex minus 0.2ex
}

\RenewDocumentCommand{\chapter}{}{\wb@chapter}

\NewDocumentCommand{\wb@addsection}{m}{
	{\centering\bfseries#1\par}
	\nobreak\global\@nobreaktrue\clubpenalty\@M
	\parindent\wb@parindent
}

\NewDocumentCommand{\wb@section}{som}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_wb_remove_trailing_period:N \l_tmpa_tl
	\fefudoc_wb_correct_quoting:N \l_tmpa_tl
	\ifhmode\par\fi
	\addvspace{1ex plus 0.5ex minus 0.1ex}
	\parindent\z@
	\if@wb@aftersection\penalty\wb@secsecvpenalty\fi
	\IfBooleanTF {#1} {
		\addcontentsline{toc}{section}{\tl_use:N \l_tmpa_tl}
		\wb@addsection{\tl_use:N \l_tmpa_tl}
	}{
		\refstepcounter{section}
		\addcontentsline{toc}{section}{\protect{\thesection}\ \tl_use:N \l_tmpa_tl}
		\wb@addsection{\protect{\thesection}.\ \tl_use:N \l_tmpa_tl}
	}
	\@wb@aftersectiontrue\everypar{\@wb@aftersectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip1ex plus 0.5ex minus 0.2ex
}

\RenewDocumentCommand{\section}{}{\wb@section}

\NewDocumentCommand{\wb@addsubsection}{m}{
	{\centering\bfseries\itshape#1\par}
	\nobreak\global\@nobreaktrue\clubpenalty\@M
	\parindent\wb@parindent
}

\NewDocumentCommand{\wb@subsection}{som}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_wb_remove_trailing_period:N \l_tmpa_tl
	\fefudoc_wb_correct_quoting:N \l_tmpa_tl
	\parindent\z@\ifhmode\par\fi
	\addvspace{1ex plus 0.5ex minus 0.1ex}
	\if@wb@aftersection\penalty\wb@secsecvpenalty\fi
	\IfBooleanTF{#1}{
		\addcontentsline{toc}{subsection}{\tl_use:N \l_tmpa_tl}
		\wb@addsubsection{\tl_use:N \l_tmpa_tl}
	}{
		\refstepcounter{subsection}
		\addcontentsline{toc}{subsection}{\protect{\thesubsection}.\ \tl_use:N \l_tmpa_tl}
		\wb@addsubsection{\protect{\thesubsection}.\ \tl_use:N \l_tmpa_tl}
	}
	\@wb@aftersectiontrue\everypar{\@wb@aftersectionfalse\global\@nobreakfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
	\vskip1ex plus 0.5ex minus 0.2ex
}

\RenewDocumentCommand{\subsection}{}{\wb@subsection}

\NewDocumentCommand{\wb@addsubsubsection}{m}{
	\textbf{#1}
	\vadjust{\penalty\@medpenalty\clubpenalty\@M}
}

\NewDocumentCommand{\wb@subsubsection}{som}{
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_wb_correct_quoting:N \l_tmpa_tl
	\tl_set_eq:NN \l_tmpb_tl \l_tmpa_tl
	\fefudoc_wb_remove_trailing_period:N \l_tmpb_tl
	\ifhmode\par\fi
	\addvspace{0.5em plus 0.5em minus 0.1em}
	\if@wb@aftersection\penalty\wb@secsecvpenalty\fi
	\IfBooleanTF{#1}{
		\addcontentsline{toc}{subsubsection}{\tl_use:N \l_tmpb_tl}
		\wb@addsubsubsection{\tl_use:N \l_tmpa_tl}
	}{
		\refstepcounter{subsubsection}
		\addcontentsline{toc}{subsubsection}{\protect{\thesubsubsection}\ \tl_use:N \l_tmpb_tl}
		\wb@addsubsubsection{\protect{\thesubsubsection}.\ \tl_use:N \l_tmpa_tl}
	}
	%\@wb@aftersectiontrue\everypar{\@wb@aftersectionfalse\everypar{}}
	\IfValueT{#2}{\label{#2}}
}


\RenewDocumentCommand{\subsubsection}{}{\wb@subsubsection}

\int_compare:nNnT \g_fefudoc_wb_version_int > 1 {
	\NewDocumentCommand{\wb@paragraph}{som}{
		\ifhmode\par\fi
		\if@wb@aftersection\@wb@aftersectionfalse\penalty\wb@secsecvpenalty\everypar{}\else\@afterindenttrue\if@nobreak\everypar{}\else\addvspace{2.5ex plus 1ex minus.2ex}\penalty\@M\fi\fi
		\noindent{\bfseries #3}\global\@nobreakfalse\clubpenalty\@M\everypar{}
		\hskip1em\ignorespaces
	}

	\RenewDocumentCommand{\paragraph}{}{\wb@paragraph}

	\NewDocumentCommand{\wb@subparagraph}{som}{
		\ifhmode\par\fi
		\if@wb@aftersection\@wb@aftersectionfalse\penalty\wb@secsecvpenalty\everypar{}\else\@afterindenttrue\if@nobreak\everypar{}\else\addvspace{2.5ex plus 1ex minus.2ex}\penalty\@M\fi\fi
		{\bfseries #3}\global\@nobreakfalse\clubpenalty\@M\everypar{}
		\hskip1em\ignorespaces
	}
}

\RenewDocumentCommand{\subparagraph}{}{\wb@subparagraph}

\RenewDocumentCommand{\appendix}{}{\par
	\newcounter{appendix}
	\committotalcounters{}
	\renewcommand{\appendixname}{}
	\gdef\thechapter{\@Alph\c@appendix}
	\renewcommand{\chapter}{\wb@appendix}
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

\NewDocumentCommand {\authors} {m} {
	\seq_if_empty:NF {\g_fefudoc_wb_author_name_seq} {\msg_error:nn {details/workbook} {msg_multiple_author_list}}
	\clist_set:Nn \l_tmpa_clist {#1}
	\clist_use:Nn \l_tmpa_clist {}
}
\seq_gclear_new:N \g_fefudoc_wb_author_name_seq
\seq_gclear_new:N \g_fefudoc_wb_author_degree_seq
\seq_gclear_new:N \g_fefudoc_wb_author_employment_seq
\seq_gclear_new:N \g_fefudoc_wb_author_affiliation_seq
\cs_new_protected:Nn \fefudoc_wb_normalize_affiliation:N {\regex_replace_once:nnN {^([^,]+),\ *([\w\-А-Яа-я]+)$}{\1\ \(\2\)} #1}
\DeclareDocumentCommand{\author} {m m O{Дальневосточный~федеральный~университет~(Владивосток)} m} {
	\seq_put_right:Nn \g_fefudoc_wb_author_degree_seq{#1}
	\seq_put_right:Nn \g_fefudoc_wb_author_employment_seq{#2}
	\tl_set:Nn \l_tmpa_tl {#3}
	\fefudoc_wb_normalize_affiliation:N \l_tmpa_tl
	\seq_put_right:NV \g_fefudoc_wb_author_affiliation_seq \l_tmpa_tl
	\seq_put_right:Nn \g_fefudoc_wb_author_name_seq {#4}
}
\NewDocumentCommand{\theauthorname}{O{1}} {
	\seq_item:Nn \g_fefudoc_wb_author_name_seq {#1}
}
\NewDocumentCommand{\theauthordegree}{O{1}} {
	\seq_item:Nn \g_fefudoc_wb_author_degree_seq {#1}
}
\NewDocumentCommand{\theauthoremployment} {O{1}} {
	\seq_item:Nn \g_fefudoc_wb_author_employment_seq{#1}
}
\tl_gclear_new:N \g_fefudoc_wb_institute_tl
\NewDocumentCommand{\institute}{m}{\tl_gset:Nn \g_fefudoc_wb_institute_tl {#1}}
\NewDocumentCommand{\theinstitute}{} {\tl_use:N \g_fefudoc_wb_institute_tl}
\tl_gclear_new:N \g_fefudoc_wb_udc_tl
\NewDocumentCommand{\udc}{m}{\tl_gset:Nn \g_fefudoc_wb_udc_tl {#1}}
\NewDocumentCommand{\theudc}{}{\tl_use:N \g_fefudoc_wb_udc_tl}
\tl_gclear_new:N \g_fefudoc_wb_bbc_tl
\NewDocumentCommand{\bbc}{m}{\tl_gset:Nn \g_fefudoc_wb_bbc_tl {#1}}
\NewDocumentCommand{\thebbc}{}{\tl_use:N \g_fefudoc_wb_bbc_tl}
\tl_gclear_new:N \g_fefudoc_wb_amark_tl
\NewDocumentCommand{\amark}{m}{\tl_gset:Nn \g_fefudoc_wb_amark_tl {#1}}
\NewDocumentCommand{\theamark}{}{\tl_use:N \g_fefudoc_wb_amark_tl}
\tl_gclear_new:N \g_fefudoc_wb_isbn_tl
\NewDocumentCommand{\isbn}{m}{\tl_gset:Nn \g_fefudoc_wb_isbn_tl {#1}}
\NewDocumentCommand{\theisbn}{}{\tl_use:N \g_fefudoc_wb_isbn_tl}
\tl_gclear_new:N \g_fefudoc_wb_copyrighttext_tl
\NewDocumentCommand{\copyrighttext}{m}{\tl_gset:Nn \g_fefudoc_wb_copyrighttext_tl {#1}}
\NewDocumentCommand{\thecopyrighttext}{}{\tl_use:N \g_fefudoc_wb_copyrighttext_tl}
\tl_new:N \g_fefudoc_wb_location_tl
\tl_gset:Nn \g_fefudoc_wb_location_tl {Владивосток}
\NewDocumentCommand{\location}{m}{\tl_gset:Nn \g_fefudoc_wb_location_tl {#1}}
\NewDocumentCommand{\thelocation}{}{\tl_use:N \g_fefudoc_wb_location_tl}
\tl_gclear_new:N \g_fefudoc_wb_title_tl
\RenewDocumentCommand{\title}{m}{\tl_gset:Nn \g_fefudoc_wb_title_tl {#1} \fefudoc_wb_correct_quoting:N \g_fefudoc_wb_title_tl}
\NewExpandableDocumentCommand{\thetitle}{}{\tl_use:N \g_fefudoc_wb_title_tl}
\tl_gclear_new:N \g_fefudoc_wb_issue_tl
\NewDocumentCommand{\issue}{m}{\tl_gset:Nn \g_fefudoc_wb_issue_tl {#1}}
\NewDocumentCommand{\theissue}{}{\tl_use:N \g_fefudoc_wb_issue_tl}
\tl_gclear_new:N \g_fefudoc_wb_issuetype_tl
\NewDocumentCommand{\issuetype}{m}{\tl_gset:Nx \g_fefudoc_wb_issuetype_tl {#1}}
\NewDocumentCommand{\theissuetype}{}{\tl_use:N \g_fefudoc_wb_issuetype_tl}
\tl_gclear_new:N \g_fefudoc_wb_recommendation_tl
\NewDocumentCommand{\recommendation}{m}{\tl_gset:Nn \g_fefudoc_wb_recommendation_tl {#1}}
\NewDocumentCommand{\therecommendation}{}{\tl_use:N \g_fefudoc_wb_recommendation_tl}

\int_compare:nNnT \g_fefudoc_wb_version_int > 1 {
	\NewDocumentCommand{\theyear}{}{\the\year}
	\tl_gclear_new:N \g_fefudoc_wb_sysreq_tl
	\NewDocumentCommand{\systemrequirements}{m}{\tl_gset:Nn \g_fefudoc_wb_sysreq_tl {#1}}
	\NewDocumentCommand{\thesystemrequirements}{}{\tl_use:N \g_fefudoc_wb_sysreq_tl}
	\tl_gclear_new:N \g_fefudoc_wb_pubdate_tl
	\NewDocumentCommand{\publicationdate}{m}{\tl_gset:Nn \g_fefudoc_wb_pubdate_tl {#1}}
	\NewDocumentCommand{\thepublicationdate}{}{\tl_use:N \g_fefudoc_wb_pubdate_tl}
	\tl_gclear_new:N \g_fefudoc_wb_puburl_tl
	\NewDocumentCommand{\publicationurl}{m}{\tl_gset:Nn \g_fefudoc_wb_puburl_tl {#1}}
	\NewDocumentCommand{\thepublicationurl}{}{
		\tl_set:Ne \l_tmpa_tl {\tl_to_str:N \g_fefudoc_wb_puburl_tl}
		\regex_replace_all:nnN {(.)} {\c{allowbreak}\1} \l_tmpa_tl
		\special{pdf:bann<</Subtype/Link/BS<</Type/Border/W\ 0.0 /S/S>>/A<</S/URI/URI(\tl_to_str:N \g_fefudoc_wb_puburl_tl)>>>>}\l_tmpa_tl\special{pdf:eann}
	}
	\tl_gclear_new:N \g_fefudoc_wb_pubformat_tl
	\NewDocumentCommand{\publicationformat}{m}{\tl_gset:Nn \g_fefudoc_wb_pubformat_tl {#1}}
	\NewDocumentCommand{\thepublicationformat}{}{\tl_use:N \g_fefudoc_wb_pubformat_tl}
}

\seq_gclear_new:N \g_fefudoc_wb_reviewer_name_seq
\seq_gclear_new:N \g_fefudoc_wb_reviewer_degree_seq
\seq_gclear_new:N \g_fefudoc_wb_reviewer_employment_seq
\NewDocumentEnvironment{reviewers}{} {
	\seq_if_empty:NF \g_fefudoc_wb_reviewer_name_seq {\msg_error:nn {details/workbook} {msg_multiple_reviewer_list}}
}{}
\NewDocumentCommand{\reviewer}{m m m} {
	\seq_gput_right:Nn \g_fefudoc_wb_reviewer_name_seq {#3}
	\seq_gput_right:Nn \g_fefudoc_wb_reviewer_degree_seq {#1}
	\seq_gput_right:Nn \g_fefudoc_wb_reviewer_employment_seq {#2}
}
\tl_gclear_new:N \g_fefudoc_wb_annotation_tl
\NewDocumentEnvironment{annotation} {+b}{}{\tl_gset:Nn \g_fefudoc_wb_annotation_tl {#1}}
\seq_new:N \g_fefudoc_wb_keywords_ru_seq
\seq_new:N \g_fefudoc_wb_keywords_en_seq
\NewDocumentEnvironment{keywords}{O{ru}+b}{
	\tl_set:Nx \l_tmpa_tl {#1}
	\str_case_e:nnF {\str_foldcase:V{\l_tmpa_tl}} {
		{\str_foldcase:n{ru}}{\seq_gset_split:Nnn\g_fefudoc_wb_keywords_ru_seq {,} {#2}}
		{\str_foldcase:n{en}}{\seq_gset_split:Nnn\g_fefudoc_wb_keywords_en_seq {,} {#2}}
	}{\msg_error:nnn{details/workbook}{msg_unsupported_keyword_language}{#1}}
}{}
\NewDocumentEnvironment{publisherblock}{}{}{}
\seq_gclear_new:N \g_fefudoc_wb_pub_info_seq
\NewDocumentEnvironment{publisherinfo}{+b}{
	\seq_gput_right:Nn \g_fefudoc_wb_pub_info_seq {#1}
}{}

\NewDocumentCommand{\publicationinfo}{+m}{
	\seq_gput_right:Nn \g_fefudoc_wb_pub_info_seq {#1}
}

\RenewDocumentCommand{\titlepage}{} {
	\setcounter{page}{1}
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
		\seq_map_inline:Nn \g_fefudoc_wb_author_name_seq {
			\seq_put_right:Nn \l_tmpa_seq {\fefudoc_fullname_to_initials_lastname:e{##1}}
		}
		\LARGE
		\seq_use:Nn \l_tmpa_seq {,~}\par
		\vspace{3em}
		\__fefudoc_wb_titlefontsize:\bfseries\text_uppercase:n {\thetitle}\normalfont\par
		\tl_if_empty:NTF \g_fefudoc_wb_issue_tl {\vspace{3em}}{\__fefudoc_wb_issuefontsize:\vspace{2em}\tl_use:N \g_fefudoc_wb_issue_tl\par}
		\tl_if_empty:NTF \g_fefudoc_wb_issuetype_tl {\vspace{3em}}{\__fefudoc_wb_issuetypefontsize:\vspace{1em}\tl_use:N \g_fefudoc_wb_issuetype_tl\par}
		\tl_if_empty:NTF \g_fefudoc_wb_recommendation_tl {} {\__fefudoc_wb_recommendationfontsize:\itshape\vspace{2em}Рекомендовано\par\tl_use:N \g_fefudoc_wb_recommendation_tl\normalfont\par}
		\bool_if:NT \g_fefudoc_draught_bool {
			\vspace{1ex}
			\small
			\int_compare:nNnTF {\seq_count:N \l_tmpa_seq} = {1} {
				Я\ подтверждаю
			}{
				Мы\ подтверждаем
			}
			,\ что\ эта\ работа\ является\ оригинальной\ и\ не\ была\ опубликована\ в\ другом\ месте.\ В\ настоящее\ время\ она\ не\ рассматривается\ для\ публикации\ в\ каком-либо\ другом\ издательстве.\\
			\vspace{1em}
			\seq_map_indexed_inline:Nn \l_tmpa_seq {
				\int_compare:nNnTF ##1 < {\seq_count:N \l_tmpa_seq} {
					\addunderlinedrow{\widerow{X}{} & \underlinedrow[3cm]{} & /~##2~/, & \widerow{X}{}}
					\vspace{1ex}
				}{
					\addunderlinedrow{\widerow{X}{} & \underlinedrow[3cm]{} & /~##2~/. & \widerow{X}{}}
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
	\vspace{1em}\normalfont\setlength{\parindent}{\wb@parindent}
	Рецензенты:\ 
	\clist_clear:N \l_tmpa_clist
	\int_set:Nn \l_tmpa_int {\seq_count:N \g_fefudoc_wb_reviewer_name_seq}
	\int_set:Nn \l_tmpb_int {1}
	\int_do_while:nn {\l_tmpb_int <= \l_tmpa_int}{
		\clist_clear:N \l_tmpb_clist
		\clist_put_right:Ne \l_tmpb_clist {\group_begin: \itshape \fefudoc_fullname_to_initials_lastname:e{\seq_item:Nn \g_fefudoc_wb_reviewer_name_seq \l_tmpb_int}\group_end:}
		\tl_set:Ne \l_tmpa_tl {\seq_item:Nn \g_fefudoc_wb_reviewer_degree_seq \l_tmpb_int}
		\tl_if_empty:NTF \l_tmpa_tl {} {
			\clist_put_right:Ne \l_tmpb_clist {\fefudoc_abbreviate_degree_short:e {\l_tmpa_tl}}
		}
		\clist_put_right:Ne \l_tmpb_clist {\seq_item:Nn \g_fefudoc_wb_reviewer_employment_seq {\int_use:N \l_tmpb_int}}
		\clist_put_right:Ne \l_tmpa_clist {{\clist_use:Nn \l_tmpb_clist {,~}}}
		\int_incr:N \l_tmpb_int
	}
	\clist_use:Nn \l_tmpa_clist {;~}.\par
	\vspace{1em minus 1em}
	\begin{center}
		\int_compare:nNnTF {\seq_count:N \g_fefudoc_wb_author_name_seq} < 2 {
			\textit{Автор}\par
			\textbf{\seq_item:Nn \g_fefudoc_wb_author_name_seq {1}},~
			\clist_clear:N \l_tmpa_clist
			\tl_set:Ne \l_tmpa_tl {\seq_item:Nn \g_fefudoc_wb_author_degree_seq {1}}
			\tl_if_empty:NF \l_tmpa_tl {
				\clist_put_right:Ne \l_tmpa_clist {\fefudoc_abbreviate_degree_short:e {\l_tmpa_tl}}
			}
			\clist_put_right:Nx \l_tmpa_clist {\seq_item:Nn \g_fefudoc_wb_author_employment_seq {1}}
			\clist_use:Nn \l_tmpa_clist {,~}\par
			\tl_set:Nx \l_tmpa_tl {\seq_item:Nn \g_fefudoc_wb_author_affiliation_seq {1}}
			\regex_replace_once:nnNF {^([^\(]*)\(([\w\-А-Яа-я]+)\)$} {\c{textit}{\1}\ \(\2\)} \l_tmpa_tl {
				\msg_warning:nn {details/workbook} {msg_unrecognized_affiliation}
			}
			\tl_use:N \l_tmpa_tl\par
		}{
			\textit{Авторы}\par
			\seq_set_eq:NN \l_tmpa_seq \g_fefudoc_wb_author_affiliation_seq
			\seq_remove_duplicates:N \l_tmpa_seq
			\int_compare:nNnTF {\seq_count:N \l_tmpa_seq} = {1} {
				\int_set:Nn \l_tmpa_int {1}
				\int_set:Nn \l_tmpb_int {\seq_count:N \g_fefudoc_wb_author_name_seq}
				\int_do_while:nn {\l_tmpa_int <= \l_tmpb_int} {
					\textbf{\seq_item:Nn \g_fefudoc_wb_author_name_seq {\int_use:N \l_tmpa_int}}~---~
					\clist_clear:N \l_tmpa_clist
					\tl_set:Ne \l_tmpa_tl {\seq_item:Nn \g_fefudoc_wb_author_degree_seq {\int_use:N \l_tmpa_int}}
					\tl_if_empty:NF \l_tmpa_tl {
						\clist_put_right:Ne \l_tmpa_clist {\fefudoc_abbreviate_degree_short:e {\l_tmpa_tl}}
					}
					\clist_put_right:Nx \l_tmpa_clist {\seq_item:Nn \g_fefudoc_wb_author_employment_seq {\int_use:N \l_tmpa_int}}
					\clist_use:Nn \l_tmpa_clist {,~}\par
					\int_incr:N \l_tmpa_int
				}
				\tl_set:Nx \l_tmpa_tl {\seq_item:Nn \g_fefudoc_wb_author_affiliation_seq {1}}
				\regex_replace_once:nnNF {^([^\(]*)\(([\w\-А-Яа-я]+)\)$} {\c{textit}{\1}\ \(\2\)} \l_tmpa_tl {
					\msg_warning:nn {details/workbook} {msg_unrecognized_affiliation}
				}
				\tl_use:N \l_tmpa_tl\par
			}{
				\int_set:Nn \l_tmpa_int {1}
				\int_set:Nn \l_tmpb_int {\seq_count:N \g_fefudoc_wb_author_name_seq}
				\int_do_while:nn {\l_tmpa_int <= \l_tmpb_int} {
					\textbf{\seq_item:Nn \g_fefudoc_wb_author_name_seq {\int_use:N \l_tmpa_int}}~---~
					\clist_clear:N \l_tmpa_clist
					\tl_set:Ne \l_tmpa_tl {\seq_item:Nn \g_fefudoc_wb_author_degree_seq {\int_use:N \l_tmpa_int}}
					\tl_if_empty:NF \l_tmpa_tl {
						\clist_put_right:Ne \l_tmpa_clist {\fefudoc_abbreviate_degree_short:e {\l_tmpa_tl}}
					}
					\clist_put_right:Ne \l_tmpa_clist {\seq_item:Nn \g_fefudoc_wb_author_employment_seq {\int_use:N \l_tmpa_int}}
					\clist_use:Nn \l_tmpa_clist {,~}\par
					\tl_set:Ne \l_tmpa_tl {\seq_item:Nn \g_fefudoc_wb_author_affiliation_seq {\int_use:N \l_tmpa_int}}
					\regex_replace_once:nnNF {^([^\(]*)\(([\w\-А-Яа-я]+)\)$} {\c{textit}{\1}\ \(\2\)} \l_tmpa_tl {
						\msg_warning:nn {details/workbook} {msg_unrecognized_affiliation}
					}
					\tl_use:N \l_tmpa_tl\par
					\int_incr:N \l_tmpa_int
				}
			}
		}
	\end{center}
	\vspace{1em minus 1em}
	\clist_clear:N \l_tmpa_clist
	\seq_map_inline:Nn \g_fefudoc_wb_author_name_seq {
		\tl_set:Nn \l_tmpa_tl {##1}
		\clist_put_right:Ne \l_tmpa_clist {\fefudoc_fullname_to_lastname_initials:e {\l_tmpa_tl}}
	}
	\setlength{\parindent}{\wb@parindent}\par\textbf{\clist_use:Nn \l_tmpa_clist {,\ }}\ 
	\thetitle{}:~учебное~пособие~для~вузов~/~Политехнический~институт~ДВФУ.
	\tl_if_empty:NF \g_fefudoc_wb_issue_tl {\ --\ \tl_set:No \l_tmpa_tl \g_fefudoc_wb_issue_tl \fefudoc_abbreviate_issue:e {\l_tmpa_tl}}
	\ --\ \tl_set:No \l_tmpa_tl {\g_fefudoc_wb_location_tl :\ Изд-во\ Дальневост.\ федеральн.\ ун-та}
	\int_compare:nNnTF \g_fefudoc_wb_version_int = 1 {
		\tl_use:N \l_tmpa_tl,\ \the\year{}.\ --\ 1\nobreakspace{}CD.\ [\totalpagecount*\ с.].\ --\ Систем.\ требования:\ Acrobat\ Reader,\ Foxit\ Reader\ либо\ другой\ их\ аналог.\ --\ ISBN\ \tl_use:N \g_fefudoc_wb_isbn_tl.\ --\ Текст:\ электронный.\par
	}{
		\tl_use:N \l_tmpa_tl,\ \the\year{}.
		\regex_set:Nn \l_tmpa_regex {^(.*)\.$}
		\ --\tl_if_empty:NF \g_fefudoc_wb_pubformat_tl {\ \regex_replace_once:NnN \l_tmpa_regex {\1} \g_fefudoc_wb_pubformat_tl \g_fefudoc_wb_pubformat_tl.}\ [\totalpagecount*\ с.].
		\tl_if_empty:NF \g_fefudoc_wb_sysreq_tl {\ --\ Систем.\ требования:\ \regex_replace_once:NnN \l_tmpa_regex {\1} \g_fefudoc_wb_sysreq_tl \g_fefudoc_wb_sysreq_tl.}
		\tl_if_empty:NF \g_fefudoc_wb_puburl_tl {
			\regex_replace_once:NnN \l_tmpa_regex {\1} \g_fefudoc_wb_puburl_tl
			\tl_set:Ne \l_tmpa_tl {\tl_to_str:N \g_fefudoc_wb_puburl_tl}
			\regex_replace_all:nnN {(.)} {\c{allowbreak}\1} \l_tmpa_tl
			\ --\ URL:\ \special{pdf:bann<</Subtype/Link/BS<</Type/Border/W\ 0.0 /S/S>>/A<</S/URI/URI(\tl_to_str:N \g_fefudoc_wb_puburl_tl)>>>>}\l_tmpa_tl.\special{pdf:eann}
		}
		\tl_if_empty:NF \g_fefudoc_wb_pubdate_tl {\ --\ Дата\ публикации:\ \regex_replace_once:NnN \l_tmpa_regex {\1} \g_fefudoc_wb_pubdate_tl \g_fefudoc_wb_pubdate_tl.}
		\ --\ ISBN\ \tl_use:N \g_fefudoc_wb_isbn_tl.
		\ --\ Текст:\ электронный.\par
	}
	\vspace{1em}\tl_use:N \g_fefudoc_wb_annotation_tl\par
	\seq_if_empty:NF \g_fefudoc_wb_keywords_ru_seq {\itshape Ключевые\ слова:\normalfont\ \seq_use:Nn \g_fefudoc_wb_keywords_ru_seq {,\ }}\par
	\seq_if_empty:NF \g_fefudoc_wb_keywords_en_seq {\itshape Keywords:\normalfont\ \seq_use:Nn \g_fefudoc_wb_keywords_en_seq {,\ }}\par
	\int_compare:nNnTF \g_fefudoc_wb_version_int = 1 {
		\vskip 1em plus 1fill minus 0.5em
		\seq_if_empty:NF \g_fefudoc_wb_pub_info_seq {
			\begin{center}
				\fontsize{10pt}{13.5pt}\selectfont
				\let\oldnl\\
				\def\\{\oldnl\relax}
				\seq_use:Nn \g_fefudoc_wb_pub_info_seq {\par\vspace{1em minus 0.5em}}
				\let\\\oldnl
			\end{center}
		}
		\vspace{1em minus 0.5em}
	}{
		\vspace*{\fill}
		\seq_if_empty:NF \g_fefudoc_wb_pub_info_seq {
			\begin{center}
				\fontsize{10pt}{13.5pt}\selectfont
				\let\oldnl\\
				\def\\{\oldnl\relax}
				\seq_use:Nn \g_fefudoc_wb_pub_info_seq {\par\vspace*{\fill}}
				\let\\\oldnl
			\end{center}
			\par\vspace*{\fill}
		}
	}
	\fontsize{10pt}{13pt}\selectfont
	\setlength{\parindent}{\z@}
	\hspace{\fill}Защищено\ от\ копирования \\
	ISBN\ \tl_use:N \g_fefudoc_wb_isbn_tl \hspace{\fill}\copyright{}\ ФГАОУ\ ВО\ \quot{ДВФУ},\ \the\year
	\clearpage
	\normalfont\normalsize
}

\newcounter{wb@assignment} %задачи
\counterwithin{wb@assignment}{chapter}
\NewDocumentCommand{\assignmentlist}{O{Задачи\ для\ самостоятельного\ решения}}{\section*{#1}\setcounter{wb@assignment}{\z@}}
\NewDocumentCommand{\assignment}{+o} {
	\ifhmode\par\fi\parindent\z@
	\addvspace{1ex}
	\if@wb@aftersection\penalty\wb@secsecvpenalty\fi
	\refstepcounter{wb@assignment}
	{\centering\bfseries\itshape{}Задача\ \thewb@assignment\relax\IfValueT{#1}{.\ #1.}\par\nobreak\global\@nobreaktrue\clubpenalty\@M}
	\parindent\wb@parindent
	\@wb@aftersectiontrue\everypar{\@wb@aftersectionfalse\global\@nobreakfalse\everypar{}}
}

\let\totalprintlists@base\totalprintlists
\renewcommand{\totalprintlists}{\@ifstar{\totalprintlists@base*{250}{2159}}{\totalprintlists@base{250}{2159}}}

\AtBeginDocument{
	\parskip\wb@parskip
	\parindent\wb@parindent
}

\ExplSyntaxOff

