\ProvidesClass{details/thesisreviewv1}[2025/06/21 V0.1 Андрей Чусов]
\NeedsTeXFormat{LaTeX2e}

\RequirePackage{expl3}
\ExplSyntaxOn
\int_new:N \l_fefudoc_th_review_version_int \int_set:Nn \l_fefudoc_th_review_version_int {"7FFFFFFF}
\str_new:N \g_fefudoc_th_review_type_str
\keys_define:nn {details/thesisreviewv1} {
	version.int_set:N = \l_fefudoc_th_review_version_int,
	type.choices:nn = {bachelor, specialist, master}{\str_gset:Ne \g_fefudoc_th_review_type_str \l_keys_choice_tl}
}

\IfFormatAtLeastTF{2022/06/01} {
	\ProcessKeyOptions[details/thesisreviewv1]
}{
	\RequirePackage{l3keys2e}
	\ProcessKeysOptions{details/thesisreviewv1}
}

\if_bool:N \g_fefudoc_draught_bool \PassOptionsToClass{draft}{article} \fi:

\msg_new:nnnn {details/thesisreviewv1} {msg_invalid_defendable} {Неверный~параметр~\Defendable} {Можно~использовать~"да"~или~"нет"}
\msg_new:nnnn {details/thesisreviewv1} {msg_invalid_mark} {Неверная~оценка~\Mark} {\Mark~может~принимать~числовую~оценку~от~0~до~5}

\LoadClass[twoside]{article}
\RequirePackage[russian]{babel}
\babelprovide[alph=lower, Alph=upper]{russian}
\RequirePackage[paper=a4paper]{geometry}
\RequirePackage{lineno} %has to be above csquotes
\RequirePackage{soul}
\RequirePackage{setspace}
\RequirePackage{xstring}
\RequirePackage[style=ddmmyyyy,datesep=.]{datetime2}
\RequirePackage{details/fefudocelements}
\RequirePackage{details/fontsv1}
\RequirePackage{details/contractions}
\RequirePackage{details/decode_specialty}
\let\institute\Institute\let\Institute\undefined
\let\Department\undefined

\str_case:NnF \g_fefudoc_th_review_type_str {
	{bachelor}{\cs_new_eq:Nc \fefudoc_th_review_decodespecialty:e {fefudoc_decode_bachelor:e}}
	{specialist}{\cs_new_eq:Nc \fefudoc_th_review_decodespecialty:e {fefudoc_decode_specialist:e}}
	{master} {\cs_new_eq:Nc \fefudoc_th_review_decodespecialty:e {fefudoc_decode_master:e}}
}{
	\ClassError{details/thesisreviewv1}{Unknown~type~of~thesis~review}
}
\dim_new:N \l_fefudoc_th_review_leftmargin_dim \dim_set:Nn \l_fefudoc_th_review_leftmargin_dim {2cm}
\dim_new:N \l_fefudoc_th_review_topmargin_dim \dim_set:Nn \l_fefudoc_th_review_topmargin_dim {1.5cm}
\dim_new:N \l_fefudoc_th_review_rightmargin_dim \dim_set:Nn \l_fefudoc_th_review_rightmargin_dim {1.5cm}
\dim_new:N \l_fefudoc_th_review_bottommargin_dim \dim_set:Nn \l_fefudoc_th_review_bottommargin_dim {2cm}
\geometry{
	left = \l_fefudoc_th_review_leftmargin_dim,
	top = \l_fefudoc_th_review_topmargin_dim,
	right = \l_fefudoc_th_review_rightmargin_dim,
	bottom = \l_fefudoc_th_review_bottommargin_dim,
	footskip = 1cm,
	mag = 1000,
	a4paper
}

\def\tiny{\fefudoc_fonts_setsize:nn{7pt}{7.875pt}}
\def\scriptsize{\fefudoc_fonts_setsize:nn{8pt}{9pt}}
\def\footnotesize{\fefudoc_fonts_setsize:nn{10pt}{11.25pt}}
\def\small{\fefudoc_fonts_setsize:nn{11pt}{12.375pt}}
\def\normalsize{\fefudoc_fonts_setsize:nn{12pt}{13.5pt}}
\def\large{\fefudoc_fonts_setsize:nn{14pt}{15.75pt}}
\def\Large{\fefudoc_fonts_setsize:nn{16pt}{18pt}}
\def\LARGE{\fefudoc_fonts_setsize:nn{18pt}{20.25pt}}
\def\huge{\fefudoc_fonts_setsize:nn{20pt}{22.5pt}}
\def\Huge{\fefudoc_fonts_setsize:nn{22pt}{24.75pt}}

\pagestyle{plain}
\pagenumbering{gobble}

\str_gclear_new:N \g_fefudoc_th_review_studentfullname_str
\NewDocumentCommand{\student}{m} {
	\str_gset:Ne \g_fefudoc_th_review_studentfullname_str {#1}
	\RenewDocumentCommand{\student}{} {\str_use:N \g_fefudoc_th_review_studentfullname_str}
}
\str_gclear_new:N \g_fefudoc_th_review_subject_str
\NewDocumentCommand{\subject}{m} {
	\str_gset:Ne \g_fefudoc_th_review_subject_str {#1}
	\RenewDocumentCommand{\subject}{} {\str_use:N \g_fefudoc_th_review_subject_str}
}

\str_gclear_new:N \g_fefudoc_th_review_tutorfullname_str
\clist_gclear_new:N \g_fefudoc_th_review_tutortitles_clist
\NewDocumentCommand{\tutor}{mmmm} {
	\tl_set:Ne \l_tmpa_tl {#3}
	\tl_if_empty:NF \l_tmpa_tl {\clist_put_right:Ne \g_fefudoc_th_review_tutortitles_clist {\fefudoc_abbreviate_employment:e {\l_tmpa_tl}}}
	\tl_set:Ne \l_tmpa_tl {#2}
	\tl_if_empty:NF \l_tmpa_tl {\clist_put_right:Ne \g_fefudoc_th_review_tutortitles_clist {\fefudoc_abbreviate_rank_long:e {\l_tmpa_tl}}}
	\tl_set:Ne \l_tmpa_tl {#1}
	\tl_if_empty:NF \l_tmpa_tl {\clist_put_right:Ne \g_fefudoc_th_review_tutortitles_clist {\fefudoc_abbreviate_degree_long:e {\l_tmpa_tl}}}
	\str_gset:Ne \g_fefudoc_th_review_tutorfullname_str {#4}
}

\str_gclear_new:N \g_fefudoc_th_review_specialtycode_str
\tl_gclear_new:N \g_fefudoc_th_review_specialtydescription_tl
\tl_clear_new:N \l_fefudoc_th_review_specialtyfull_tl
\NewDocumentCommand{\specialty}{mo}{
	\str_set:Ne \g_fefudoc_th_review_specialtycode_str {#1}
	\IfValueTF{#2}{
		\tl_set:Ne \g_fefudoc_th_review_specialtydescription_tl {#2}
		\tl_set:Nn \l_fefudoc_th_review_specialtyfull_tl {
			\g_fefudoc_th_review_specialtycode_str{}~«\g_fefudoc_th_review_specialtydescription_tl{}»
		}
	}{
		\tl_gset:Ne \g_fefudoc_th_review_specialtydescription_tl {\fefudoc_th_review_decodespecialty:e {\g_fefudoc_th_review_specialtycode_str}}
		\tl_if_empty:NTF \g_fefudoc_th_review_specialtydescription_tl{
			\tl_set:Nn \g_fefudoc_th_review_specialtydescription_tl {
				\todo{НЕИЗВЕСТНАЯ\ СПЕЦИАЛЬНОСТЬ\ \g_fefudoc_th_review_specialtycode_str}
			}
			\tl_set_eq:NN \l_fefudoc_th_review_specialtyfull_tl \g_fefudoc_th_review_specialtydescription_tl
		}{
			\tl_set:Nn \l_fefudoc_th_review_specialtyfull_tl {
				\g_fefudoc_th_review_specialtycode_str{}~«\g_fefudoc_th_review_specialtydescription_tl{}»
			}
		}
	}
}

\str_gclear_new:N \g_fefudoc_th_review_profile_str
\NewDocumentCommand{\profile}{m}{
	\str_gset:Ne \g_fefudoc_th_review_profile_str {#1}
	\RenewDocumentCommand{\profile}{}{\str_use:N \g_fefudoc_th_review_profile_str}
}

\skip_new:N \l_fefudoc_th_review_par_skip
\skip_set:Nn \l_fefudoc_th_review_par_skip {\the\parskip}
\skip_new:N \l_fefudoc_th_review_headerpar_skip
\skip_set:Nn \l_fefudoc_th_review_headerpar_skip {1em}
\cs_new:Nn \fefudoc_th_review_makesection:n {
	\setlength{\parskip}{\skip_use:N \l_fefudoc_th_review_headerpar_skip}
	\par{\bfseries #1}
	\setlength{\parskip}{\skip_use:N \l_fefudoc_th_review_par_skip}
	\nopagebreak\par
}
\cs_generate_variant:Nn \fefudoc_th_review_makesection:n {e}

\NewDocumentCommand{\Actuality}{}{\fefudoc_th_review_makesection:n{Актуальность~работы}}
\NewDocumentCommand{\WorkingProcess}{}{\fefudoc_th_review_makesection:n{Характеристика~работы~обучающегося}}
\NewDocumentCommand{\Drawbacks}{}{\fefudoc_th_review_makesection:n{Замечания~по~работе~обучающегося}}
\NewDocumentCommand{\Defendable}{O{да}}{
	\str_case:enF {\str_casefold:n{#1}} {
		{да}{\bool_set_true:N}
		{д}{\bool_set_true:N}
		{yes}{\bool_set_true:N}
		{y}{\bool_set_true:N}
		{нет}{\bool_set_false:N}
		{н}{\bool_set_false:N}
		{no}{\bool_set_false:N}
		{n}{\bool_set_false:N}
	}{\msg_error:nn{details/thesisreviewv1}{msg_invalid_defendable}\bool_set_false:N}
	\l_tmpa_bool
	\fefudoc_th_review_makesection:n{Допуск~к~защите} Выпускная~квалификационная~работа~студента~\fefudoc_fullname_to_lastname_initials:V \g_fefudoc_th_review_studentfullname_str{}~по~теме~«\g_fefudoc_th_review_subject_str{}»~
	\bool_if:NF \l_tmpa_bool {не~}
	отвечает~основным~требованиям,~предъявляемым~к~квалификационным~работам~выпускника~университета~по~направлению/специальности~\l_fefudoc_th_review_specialtyfull_tl{}~и~
	\bool_if:NF \l_tmpa_bool {не~}
	может~быть~рекомендована~к~защите.
}
\NewDocumentCommand{\Mark}{m} {
	\str_case:enF {\str_casefold:n{#1}} {
		{5}{\str_set:Nn \l_tmpa_str {отлично} \int_set:Nn \l_tmpa_int {5}}
		{отлично}{\str_set:Nn \l_tmpa_str {отлично} \int_set:Nn \l_tmpa_int {5}}
		{отл}{\str_set:Nn \l_tmpa_str {отлично} \int_set:Nn \l_tmpa_int {5}}
		{4}{\str_set:Nn \l_tmpa_str {хорошо} \int_set:Nn \l_tmpa_int {4}}
		{хорошо}{\str_set:Nn \l_tmpa_str {хорошо} \int_set:Nn \l_tmpa_int {4}}
		{хор}{\str_set:Nn \l_tmpa_str {хорошо} \int_set:Nn \l_tmpa_int {4}}
		{3}{\str_set:Nn \l_tmpa_str {удовлетворительно} \int_set:Nn \l_tmpa_int {3}}
		{удовлетворительно}{\str_set:Nn \l_tmpa_str {удовлетворительно} \int_set:Nn \l_tmpa_int {3}}
		{удовл}{\str_set:Nn \l_tmpa_str {удовлетворительно} \int_set:Nn \l_tmpa_int {3}}
		{2}{\str_set:Nn \l_tmpa_str {неудовлетворительно} \int_set:Nn \l_tmpa_int {2}}
		{не~удовлетворительно}{\str_set:Nn \l_tmpa_str {неудовлетворительно} \int_set:Nn \l_tmpa_int {2}}
		{неудовлетворительно}{\str_set:Nn \l_tmpa_str {неудовлетворительно} \int_set:Nn \l_tmpa_int {2}}
		{неуд}{\str_set:Nn \l_tmpa_str {неудовлетворительно} \int_set:Nn \l_tmpa_int {2}}
		{1}{\str_set:Nn \l_tmpa_str {неудовлетворительно} \int_set:Nn \l_tmpa_int {1}}
		{0}{\str_set:Nn \l_tmpa_str {неудовлетворительно} \int_set:Nn \l_tmpa_int {0}}
	}{
		\msg_error:nn {details/thesisreviewv1} {msg_invalid_mark}
	}
	\fefudoc_th_review_makesection:n{Оценка~труда~выпускника~(выпускницы)}
	Работу~студента~\fefudoc_fullname_to_lastname_initials:V \g_fefudoc_th_review_studentfullname_str{}~оцениваю~на~\str_use:N \l_tmpa_str.
	\int_compare:nNnT \l_tmpa_int > 2 {
		\space При~успешной~защите~ВКР~ему~(ей)~может~быть~присвоена~квалификация~
		\str_case:Nn \g_fefudoc_th_review_type_str {
			{master}{магистра}
			{specialist}{специалиста}
			{bachelor}{бакалавра}
		}.
	}
}

\int_zero_new:N \l_fefudoc_th_review_recommendation_int
\NewDocumentCommand{\Recomendations}{}{\fefudoc_th_review_makesection:n{Рекомендации}}
\NewDocumentCommand{\RecomendedForScience}{}{
	\int_incr:N \l_fefudoc_th_review_recommendation_int
	\int_to_arabic:n \l_fefudoc_th_review_recommendation_int.~
	Следует~отметить~склонность~студента~
	\fefudoc_fullname_to_lastname_initials:V \g_fefudoc_th_review_studentfullname_str{}~
	к~научной~работе.\par
}
\NewDocumentCommand{\RecomendedForPublication}{}{
	\int_incr:N \l_fefudoc_th_review_recommendation_int
	\int_to_arabic:n \l_fefudoc_th_review_recommendation_int.~
	Результаты~работы~студента~
	\fefudoc_fullname_to_lastname_initials:V \g_fefudoc_th_review_studentfullname_str{}~
	рекомендованы~к~опубликованию.\par
}
\NewDocumentCommand{\RecomendedForFurtherEducation}{}{
	\int_incr:N \l_fefudoc_th_review_recommendation_int
	\int_to_arabic:n \l_fefudoc_th_review_recommendation_int.~
	\fefudoc_fullname_to_lastname_initials:V \g_fefudoc_th_review_studentfullname_str{}~
	может~быть~рекомендован(а)~для~продолжения~обучения~в~
	\str_case:Nn \g_fefudoc_th_review_type_str {
		{master}{аспирантуре}
		{specialist}{магистратуре}
		{bachelor}{бакалавриате}
	}.\par
}

\cs_new_protected:Nn \fefudoc_th_review_front:
{
	\setlength\linenumbersep{\z@}
	\setlength{\parindent}{\z@}
	\int_compare:nT {1 < \l_fefudoc_th_review_version_int} {
		\begin{center}
			\fefulogo\par
			\normalsize
			МИНИСТЕРСТВО~НАУКИ~И~ВЫСШЕГО~ОБРАЗОВАНИЯ~РОССИЙСКОЙ~ФЕДЕРАЦИИ\par
			Федеральное~государственное~автономное~образовательное~учреждение~высшего~образования\par
			\large
			{\bfseries «Дальневосточный~федеральный~университет»}\par
			(ДВФУ)\par
			\IfSubStr{\@Institute}{(Школа)}{
				\StrCut[-1]{\@Institute}{(Школа)}\csA\csB \textbf{\csA}\par {\normalsize(Школа)} \csB%
			}{\textbf{\@Institute}}\par
			\vspace{2em}
		\end{center}
	}
	\normalsize
	\begin{center}
	\textbf{ОТЗЫВ}\par
	{\bfseries
		руководителя~
		\int_compare:nNnT 1 < \l_fefudoc_th_review_version_int {ВКР~}
		на~работу~обучающегося
	}\par
	\vspace{1em}
	\addunderlinedrow{\widerow{0.75cm}{} & \underlinedrow[X]{\str_use:N \g_fefudoc_th_review_studentfullname_str}[\textit{фамилия,~имя,~отчество~полностью}] & \widerow{0.75cm}{}}
	\vspace{1ex}
	\addunderlinedrow{\widerow{0.75cm}{} & \underlinedrow[X]{\l_fefudoc_th_review_specialtyfull_tl}[\textit{направление~подготовки/специальность}] & \widerow{0.75cm}{}}
	\vspace{1ex}
	\addunderlinedrow{\widerow{0.75cm}{} & \underlinedrow[X]{\g_fefudoc_th_review_profile_str}[\itshape\str_case:Nn \g_fefudoc_th_review_type_str {{bachelor}{профиль}{specialist}{профиль}{master}{магистерская~программа}}] & \widerow{0.75cm}{}}
	\vspace{1em}
	{\bfseries над~выпускной~квалификационной~работой~
		\str_case:Nn \g_fefudoc_th_review_type_str {
			{bachelor}{бакалавра}
			{specialist}{специалиста}
			{master} {магистра}
		}
	}\par
	\begin{minipage}{\textwidth - 1.5cm}
		\setlength\linenumbersep{0pt}% let the "line numbers" start directly at the text
		\renewcommand{\thelinenumber}{\tikz[overlay]\draw ((0,-1pt) -- ++(\textwidth,0);}%
		\begin{center}
			\begin{internallinenumbers}
				\textbf{«\g_fefudoc_th_review_subject_str{}»}
			\end{internallinenumbers}
			\vspace{-1mm}
			{\footnotesize\textit{название~работы~в~точном~соответствии~с~заданием}}
		\end{center}
	\end{minipage}
	\end{center}
}

\cs_new:Nn \fefudoc_th_review_foot: {
	\vspace{1em}Руководитель~ВКР:\par
	\addunderlinedrow{\underlinedrow[9cm]{\clist_use:Nn \g_fefudoc_th_review_tutortitles_clist {,\ }}[\textit{должность,\ уч.\ степень,\ уч.\ звание}] & \widerow{1cm}{} & \underlinedrow[X]{\fefudoc_fullname_to_lastname_initials:V \g_fefudoc_th_review_tutorfullname_str}[\textit{Фамилия\ И.\ О.}]}
	\vspace{2em}
	\addunderlinedrow{\underlinedrow[5.5cm]{}[\textit{дата}] & \widerow{4.5cm}{} & \underlinedrow[X]{}[\textit{подпись}]}
}

\AtBeginDocument{\fefudoc_th_review_front:{}}
\AtEndDocument{\fefudoc_th_review_foot:{}
} %AtEndDocument
\ExplSyntaxOff
