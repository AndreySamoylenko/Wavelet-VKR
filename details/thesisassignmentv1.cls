\ProvidesClass{details/thesisassignmentv1}[2026/07/16 V1.0 Андрей Чусов]
\NeedsTeXFormat{LaTeX2e}
\RequirePackage{tabularray}
\ExplSyntaxOn
\int_zero_new:N \g_fefudoc_th_assign_version_int
\keys_define:nn {details/thesisassignmentv1} {
	version.int_set:N=\g_fefudoc_th_assign_version_int
}
\IfFormatAtLeastTF{2022/06/01} {
	\ProcessKeyOptions[details/thesisassignmentv1]
}{
	\RequirePackage{l3keys2e}
	\ProcessKeysOptions{details/thesisassignmentv1}
}
\msg_new:nnn {details/thesisassignmentv1} {msg_unsupported_version_number} {Unsupported~version~number.}

\bool_if:nF {\int_compare_p:nNn \g_fefudoc_th_assign_version_int = 1} {
	\msg_critical:nn {details/thesisassignmentv1} {msg_unsupported_version_number}
}
\LoadClass[oneside]{details/thesisassignmentbasev1}
\RequirePackage{details/contractions}
\RequirePackage{tikz} \usetikzlibrary{calc}
\RequirePackage{lineno} %has to be above csquotes

\geometry{
	right = 1cm,
}
\str_gclear_new:N \l_fefudoc_th_assign_defensedate_str
\NewDocumentCommand{\DefenseDate}{m} {
	\tl_set:Ne \l_tmpa_tl {#1}
	\regex_replace_all:nnN {(\d)\ *\-+\ *(\d)}{\1\ --\ \2} \l_tmpa_tl
	\str_set:Ne \l_fefudoc_th_assign_defensedate_str \l_tmpa_tl
}
\str_clear_new:N \l_fefudoc_th_assign_education_head_degree_str
\str_clear_new:N \l_fefudoc_th_assign_education_head_fullname_str
\NewDocumentCommand{\EducationProgramHead}{mm} {
	\str_set:Ne \l_fefudoc_th_assign_education_head_degree_str {#1}
	\str_set:Ne \l_fefudoc_th_assign_education_head_fullname_str {#2}
}
\str_clear_new:N \l_fefudoc_th_assign_department_head_degree_str
\str_clear_new:N \l_fefudoc_th_assign_department_head_fullname_str
\NewDocumentCommand{\DepartmentHead}{mm} {
	\str_set:Ne \l_fefudoc_th_assign_department_head_degree_str {#1}
	\str_set:Ne \l_fefudoc_th_assign_department_head_fullname_str {#2}
}
\tl_new:N \__fefudoc_th_assign_approvedblock_tl \tl_set:Nn \__fefudoc_th_assign_approvedblock_tl
{
	\hfill\begin{minipage}{17em}
		\normalsize
		{\centering\Large УТВЕРЖДЕНО\par}

		Руководитель~ОП
		\addunderlinedrow{\underlinedrow[X]{\str_use:N \l_fefudoc_th_assign_education_head_degree_str}[(ученая~степень,~должность)]}
		\addunderlinedrow[1pt]{\underlinedrow[X]{}[(подпись)] & \underlinedrow[X]{\str_use:N \l_fefudoc_th_assign_education_head_fullname_str}[(ФИО)]}
		\addunderlinedrow{« & \underlinedrow[3em]{} & » & \underlinedrow[X]{} & \the\year{}~г.}

		\vspace{12pt}
		Директор~департамента
		\addunderlinedrow{\underlinedrow[X]{\str_use:N \l_fefudoc_th_assign_department_head_degree_str}[(ученая~степень,~звание)]}
		\addunderlinedrow[1pt]{\underlinedrow[X]{}[(подпись)] & \underlinedrow[X]{\l_fefudoc_th_assign_department_head_fullname_str}[(ФИО)]}
		\addunderlinedrow{« & \underlinedrow[3em]{} & » & \underlinedrow[X]{} & \the\year{}~г.}
	\end{minipage}
}
\NewDocumentEnvironment{Assignment}{}{%
	\group_begin:
	\setlength\linenumbersep{\z@}% let the "line numbers" start directly at the text
	\setlength{\parindent}{\z@}
	\addunderlinedrow{\underlinedrow{Студенту} & \underlinedrow[X]{\Student}[(Фамилия,~Имя,~Отчество)] & \underlinedrow{Группа~\Group}[(номер~группы)]}
	
	\setstretch{1.2}\normalsize
	\renewcommand{\thelinenumber}{\tikz[overlay]\draw ((0,-1pt) -- ++(\textwidth,0);}%
	\int_zero:N \l_tmpa_int
	% the font and color of the numbers must be set explicitly
	%\renewcommand\linenumberfont{\selectfont\color{black}}
	% start "line numbering", i.e. the grid
	\begin{linenumbers}%
}{\end{linenumbers}\group_end:}
\cs_new_protected:Nn \__fefudoc_th_assign_add:nn {
	\int_incr:N \l_tmpa_int
	\int_to_arabic:v {l_tmpa_int}.~#1\hspace{1cm}#2\par
}
\NewDocumentCommand{\AssignmentTheme}{m}{\__fefudoc_th_assign_add:nn{Наименование~темы}{#1.}}
\NewDocumentCommand{\AssignmentReason}{m}{\__fefudoc_th_assign_add:nn{Основания~для~разработки}{#1}}
\NewDocumentCommand{\AssignmentSources}{m}{\__fefudoc_th_assign_add:nn{Источники~разработки}{#1}}
\NewDocumentCommand{\AssignmentRequirements}{m}{\__fefudoc_th_assign_add:nn{Технические~требования}{#1}}
\NewDocumentCommand{\AssignmentExtraRequirements}{m}{\__fefudoc_th_assign_add:nn{Дополнительные~требования}{#1}}
\NewDocumentCommand{\AssignmentTopics}{m}{\__fefudoc_th_assign_add:nn{Перечень~разработанных~вопросов}{#1}}
\NewDocumentCommand{\AssignmentPosters}{m}{\__fefudoc_th_assign_add:nn{Перечень~графического~материала~(с~точным~указанием~обязательных~плакатов)}{#1}}
\UseTblrLibrary{counter}
\cs_new_protected:Nn \__fefudoc_th_assign_add_dash_space:n {
	\group_begin:
	\tl_set:Ne \l_tmpa_tl {#1}
	\regex_replace_once:nnN {^(.*\d)\s*\-+\s*(\d.*)}{\1\ --\ \2} \l_tmpa_tl
	\tl_use:N \l_tmpa_tl
	\group_end:
}
\NewDocumentEnvironment{AssignmentPlan}{}{
	\begin{center}КАЛЕНДАРНЫЙ~ГРАФИК~ВЫПОЛНЕНИЯ~РАБОТЫ\nopagebreak\vspace{1em}\par

	\begin{tblr}[expand=\AssignmentPlanEntry]
	{
		hlines={0.5pt}, vlines={0.5pt},
		columns={valign=m},
		column{1}={halign=c, wd=1.5cm},
		column{2}={halign=l, wd=6.3cm},
		column{3}={halign=c, wd=3.9cm},
		column{4}={halign=l, wd=4cm},
		row{1}={halign=c, ht=2cm},
		rowsep=2pt,colsep=2pt
	}
	№~п/п & Наименование~этапов~дипломного~проекта~(работы) & Срок~выполнения~этапов~дипломного~проекта~(работы) & Примечание
}{
	\end{tblr}
	\end{center}
}
\newcommand\AssignmentPlanEntry[3]{
	\\
	\int_to_arabic:n {\c@rownum - 1}. & #1 & \__fefudoc_th_assign_add_dash_space:n {#2} & #3
}

\tl_new:N \__fefudoc_th_assign_frontpage_tl \tl_set:Nn \__fefudoc_th_assign_frontpage_tl {
		\@topblock
		\tl_use:N \__fefudoc_th_assign_approvedblock_tl \par
		\vspace{1em}
		\Large\begin{center}\textbf{З~А~Д~А~Н~И~Е}\par\par
		\textbf{на~выпускную~квалификационную~работу}\end{center}\par
		\vspace{1em}
		\normalsize
}

\AtBeginDocument{\tl_use:N \__fefudoc_th_assign_frontpage_tl}
\AtEndDocument{
	\vspace{1em}
	\addunderlinedrow[2ex][ll]{Дата~выдачи~задания & \underlinedrow[X]{\str_use:N \l_fefudoc_th_assign_date_str}}\par
	\vspace{1em}
	\addunderlinedrow[2ex][ll]{Срок~представления~к~защите & \underlinedrow[X]{\str_use:N \l_fefudoc_th_assign_defensedate_str}}\par
	\vspace{1em}
	\addunderlinedrow[2ex]{Руководитель~ВКР & \widerow{X}{} & \underlinedrow[6.59cm]{}[(подпись)] & \widerow{X}{} & \underlinedrow[4.5cm]{\fefudoc_fullname_to_lastname_initials:V \l_fefudoc_th_assign_tutor_str}[(ФИО)]}
	\vspace{1em}
	\addunderlinedrow[2ex][lc]{\widerow{\widthof{Руководитель~ВКР}}{Студент} & \widerow{X}{} & \underlinedrow[6.59cm]{}[(подпись)] & \widerow{X}{} & \underlinedrow[4.5cm]{\fefudoc_fullname_to_lastname_initials:V \l_fefudoc_th_assign_student_str}[(ФИО)]}
} %AtEndDocument
