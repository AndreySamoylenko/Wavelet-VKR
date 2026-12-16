\ProvidesClass{details/thesisassignmentv2}[2026/06/25 V1.0 Андрей Чусов]
\NeedsTeXFormat{LaTeX2e}
\RequirePackage{expl3}

\ExplSyntaxOn
\int_zero_new:N \g_fefudoc_th_assign_version_int
\keys_define:nn {details/thesisassignmentv2} {
	version.int_set:N = \g_fefudoc_th_assign_version_int
}

\IfFormatAtLeastTF{2022/06/01} {
	\ProcessKeyOptions[details/thesisassignmentv2]
}{
	\RequirePackage{l3keys2e}
	\ProcessKeysOptions{details/thesisassignmentv2}
}

\msg_new:nnn {details/thesisassignmentv2} {msg_unsupported_version_number} {Unsupported~version~number.}

\bool_if:nT {\int_compare_p:nNn \g_fefudoc_th_assign_version_int < 2} {
	\msg_critical:nn {details/thesisassignmentv2} {msg_unsupported_version_number}
}

\LoadClass[twoside] {details/thesisassignmentbasev1}

\RequirePackage{details/decode_specialty}
\RequirePackage{details/contractions}
\RequirePackage{tikz} \usetikzlibrary{calc}
\RequirePackage{lineno} %has to be above csquotes

\int_compare:nNnT \g_fefudoc_th_assign_version_int > 2 {
	\cs_gset_protected:Nn \fefudoc_th_assign_clean_date_set_str:Nn {
		\group_begin:
		\tl_set:Ne \l_tmpa_tl {#2}
		\regex_replace_all:nnNTF {^\D*(\d{1,2})\s*\.\s*(\d{1,2})\s*\.\s*(\d+).*$} {\1\.\2\.\3\ г\.} \l_tmpa_tl {
			\str_gset:NV #1 \l_tmpa_tl
		}{
			\tl_set:Nn \l_tmpa_tl {#2}
			\regex_replace_all:nnN {\~} {\c{c_space_tl}} \l_tmpa_tl
			\str_gset:Ne #1 \l_tmpa_tl
		}
		\group_end:
	}
	\tl_new:N \l_fefudoc_th_assign_specialty_description_tl
	\tl_set:Nn \l_fefudoc_th_assign_specialty_description_tl {
		\str_if_empty:NT \l_fefudoc_th_assign_specialty_str {
			\fefudoc_th_assign_getgroupspecialty:Nn \l_fefudoc_th_assign_specialty_str \l_fefudoc_th_assign_group_str
		}
		\tl_set:Ne \l_fefudoc_th_assign_specialty_description_tl {\fefudoc_decode_specialty:VF \l_fefudoc_th_assign_specialty_str {\todo{НЕИЗВЕСТНАЯ~СПЕЦИАЛЬНОСТЬ}}}
		\tl_use:N \l_fefudoc_th_assign_specialty_description_tl
	}

	\RenewDocumentCommand{\Specialty}{mo} {
		\tl_set:Ne \l_fefudoc_th_assign_specialty_tl {#1}
		\tl_set:Ne \l_fefudoc_th_assign_specialty_str {#1}
		\IfValueT{#2} {
			\tl_set:Nn \l_fefudoc_th_assign_specialty_description_tl {#2}
		}
		\RenewExpandableDocumentCommand{\Specialty}{}{\tl_use:N \l_fefudoc_th_assign_specialty_str}
	}
	\NewDocumentCommand{\SpecialtyDescription}{} {\tl_use:N \l_fefudoc_th_assign_specialty_description_tl}
}

\str_clear_new:N \l_fefudoc_th_assign_acceptancedate_str
\NewDocumentCommand{\AssignmentAcceptanceDate}{m}{
	\fefudoc_th_assign_clean_date_set_str:Nn \l_fefudoc_th_assign_acceptancedate_str {#1}
}
\cs_new_protected:Nn \__fefudoc_th_assign_add:nn {
	\int_incr:N \l_tmpa_int
	\c@linenumber=\z@
	\begin{linenumbers} \group_begin:
		\hcoffin_set:Nn \l_tmpa_coffin {\int_to_arabic:v {l_tmpa_int}.~#1~}
		\dim_set:Nn \l_tmpa_dim {\coffin_wd:N \l_tmpa_coffin}
		\tikz[overlay]\draw(\l_tmpa_dim, -\p@) -- (\textwidth, -\p@);
		\coffin_typeset:Nnnnn \l_tmpa_coffin l H \z@ \z@
		#2
	\group_end: \end{linenumbers}\par
}
\NewDocumentEnvironment{Assignment}{}{%
	\group_begin:
	\setlength\linenumbersep{\z@}% let the "line numbers" start directly at the text
	\setlength{\parskip}{1.5\baselineskip}
	\int_zero:N \l_tmpa_int
	\setstretch{1.2}\normalsize
	\renewcommand{\thelinenumber}{\tikz[overlay]\draw ((0,-\p@) -- ++(\textwidth,0);}%
	% the font and color of the numbers must be set explicitly
	%\renewcommand\linenumberfont{\selectfont\color{black}}
	% start "line numbering", i.e. the grid
	\firstlinenumber{\@ne}
}{\__fefudoc_th_assign_add:nn{Дата~выдачи~задания:}{\str_use:N \l_fefudoc_th_assign_date_str}\group_end:}
\NewDocumentCommand{\AssignmentTheme}{m}{\__fefudoc_th_assign_add:nn{Тема~работы:}{#1}}
\NewDocumentCommand{\AssignmentDueTime}{m}{\fefudoc_th_assign_clean_date_set_str:Nn \l_tmpa_str {#1} \__fefudoc_th_assign_add:nn{Срок~сдачи~студентом~законченной~работы:} \l_tmpa_str}
\NewDocumentCommand{\AssignmentCoverage}{m}{\__fefudoc_th_assign_add:nn{Исходные~данные~по~работе:}{#1}}
\NewDocumentCommand{\AssignmentTopics}{m}{\__fefudoc_th_assign_add:nn{Содержание~работы~(перечень~подлежащих~разработке~вопросов):}{#1}}
\NewDocumentCommand{\AssignmentPosters}{m}{\__fefudoc_th_assign_add:nn{Перечень~графического~материала~(с~указанием~обязательных~чертежей):}{#1}}
\NewDocumentCommand{\AssignmentConsultants}{m}{\__fefudoc_th_assign_add:nn{Консультанты~по~работе:}{#1}}
\NewDocumentCommand{\AssignmentSources}{m}{\__fefudoc_th_assign_add:nn{Основные~источники~информации:}{#1}}
\int_compare:nNnT \g_fefudoc_th_assign_version_int > 2 {
	\NewDocumentCommand{\AssignmentAddParagraph}{mm} {
		\__fefudoc_th_assign_add:nn{#1}{#2}
	}
}

\tl_new:N \__fefudoc_th_assign_frontpage_tl
\tl_set:Nn \__fefudoc_th_assign_frontpage_tl {
	\setlength{\parindent}{\z@}
	\normalsize
	\begin{center}\textbf{ЗАДАНИЕ} \\ \textbf{на~выполнение~выпускной~квалификационной~работы}\end{center}
	\addvspace{1em}
	\group_begin:
	\int_compare:nNnTF \g_fefudoc_th_assign_version_int < 3 {
		\addunderlinedrow{студент & \underlinedrow[X]{\Student}[\itshape фамилия,~имя,~отчество~(при~наличии)]}
		\addunderlinedrow{\underlinedrow[X]{\tl_use:N \l_fefudoc_th_assign_specialty_tl,~\str_use:N \l_fefudoc_th_assign_group_str}[\textit{направление~подготовки,~группа}]}
	}{
		\addunderlinedrow[\p@]{обучающемуся & \underlinedrow[X]{\Student}[\itshape фамилия,~имя,~отчество~(при~наличии)]}
		\addunderlinedrow{\underlinedrow[X]{\l_fefudoc_th_assign_specialty_tl\space\l_fefudoc_th_assign_specialty_description_tl,~\l_fefudoc_th_assign_group_str}[\textit{направление~подготовки,~группа}]}
	}
}

\AtBeginDocument{\tl_use:N \__fefudoc_th_assign_frontpage_tl}
\AtEndDocument{
	\vspace{1em}
	\addunderlinedrow{Руководитель~ВКР & \widerow{X}{} & \underlinedrow[5cm]{\fefudoc_fullname_to_initials_lastname:V \l_fefudoc_th_assign_tutor_str}[\textit{И.~О.~Фамилия}] & \widerow{X}{} & \underlinedrow[5cm]{}[\textit{подпись}]}
	\vspace{2em}
	\addunderlinedrow{Задание~принял~к~исполнению & \underlinedrow[5cm]{\str_use:N \l_fefudoc_th_assign_acceptancedate_str}[\itshape дата]}
	\vspace{2em}
	\int_compare:nNnTF \g_fefudoc_th_assign_version_int < 3 {
		\addunderlinedrow[\z@][lc]{
			\widerow{\widthof{Руководитель~ВКР}}{Студент} & \widerow{X}{} &
			\underlinedrow[5cm]{\fefudoc_fullname_to_initials_lastname:V \l_fefudoc_th_assign_student_str}[\textit{И.~О.~Фамилия}] & \widerow{X}{} &
			\underlinedrow[5cm]{}[\textit{подпись}]}
	}{
		\addunderlinedrow[\z@][lc]{\widerow{\widthof{Руководитель~ВКР}}{Обучающийся} & \widerow{X}{}
		& \underlinedrow[5cm]{\fefudoc_fullname_to_initials_lastname:V \l_fefudoc_th_assign_student_str}[\textit{И.~О.~Фамилия}] & \widerow{X}{} &
		\underlinedrow[5cm]{}[\textit{подпись}]}
	}
} %AtEndDocument

\ExplSyntaxOff
