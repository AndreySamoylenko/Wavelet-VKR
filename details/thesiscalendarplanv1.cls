\ProvidesClass{details/thesiscalendarplanv1}[2026/07/20 V2.0 Андрей Чусов]
\NeedsTeXFormat{LaTeX2e}
\RequirePackage{expl3}
\ExplSyntaxOn
\int_zero_new:N \g_fefudoc_th_cal_plan_version_int
\keys_define:nn {details/thesiscalendarplanv1} {
	version.int_gset:N=\g_fefudoc_th_cal_plan_version_int
}
\bool_if:NT \g_fefudoc_draught_bool {
	\PassOptionsToClass{draft}{article}
}
\IfFormatAtLeastTF{2022/06/01} {
	\ProcessKeyOptions[details/thesiscalendarplanv1]
}{
	\RequirePackage{l3keys2e}
	\ProcessKeysOptions{details/thesiscalendarplanv1}
}
\msg_new:nnn {details/thesiscalendarplanv1} {msg_unsupported_version_number} {Unsupported~version~number.}

\bool_if:nT {\int_compare_p:nNn \g_fefudoc_th_cal_plan_version_int < 1} {
	\msg_critical:nn {details/thesiscalendarplanv1} {msg_unsupported_version_number}
}
\LoadClass[oneside]{article}
\RequirePackage[russian]{babel}
\babelprovide[alph=lower, Alph=upper]{russian}
\RequirePackage[paper=a4paper]{geometry}
\RequirePackage{details/fontsv1}
\RequirePackage{details/fefudocelements}
\RequirePackage{details/contractions}
\RequirePackage{soul}
\RequirePackage{setspace}
\RequirePackage[style=ddmmyyyy,datesep=.]{datetime2}
\RequirePackage{tabularray}
\RequirePackage{calc}

\geometry{
	paperwidth = 210mm,
	paperheight = 297mm,
	left = 3cm,
	top = 2cm,
	right = 1cm,
	bottom = 2cm,
	footskip = 1cm,
	mag = 1000,
	a4paper
}

\pagestyle{plain}
\pagenumbering{gobble}

\str_clear_new:N \l_fefudoc_th_cal_plan_student_str
\DeclareDocumentCommand{\Student}{m}{
	\str_set:Ne \l_fefudoc_th_cal_plan_student_str {#1}
	\RenewExpandableDocumentCommand{\Student}{} {
		\str_use:N \l_fefudoc_th_cal_plan_student_str
	}
}
\str_clear_new:N \l_fefudoc_th_cal_plan_group_str
\str_clear_new:N \l_fefudoc_th_cal_plan_group_specialty_str
\NewDocumentCommand{\Group}{m} {
	\tl_set:Ne \l_tmpa_tl {#1}
	\str_set:NV \l_fefudoc_th_cal_plan_group_str \l_tmpa_tl
	\regex_replace_once:nnNT {^.*?(\d+)\ *\.\ *(\d+)\ *\. *(\d+).*$} {\1\.\2\.\3} \l_tmpa_tl {
		\str_set:NV \l_fefudoc_th_cal_plan_group_specialty_str \l_tmpa_tl
	}
	\RenewExpandableDocumentCommand{\Group}{} {
		\str_use:N \l_fefudoc_th_cal_plan_group_str
	}
}

\str_clear_new:N \l_fefudoc_th_cal_plan_tutor_str
\NewDocumentCommand{\Tutor} {m} {
	\str_set:Ne \l_fefudoc_th_cal_plan_tutor_str {#1}
	\RenewExpandableDocumentCommand{\Tutor}{} {
		\str_use:N \l_fefudoc_th_cal_plan_tutor_str
	}
}

\str_clear_new:N \l_fefudoc_th_cal_plan_explicit_specialty_str
\NewDocumentCommand{\Specialty}{m}{
	\str_set:Ne \l_fefudoc_th_cal_plan_explicit_specialty_str {#1}
	\RenewExpandableDocumentCommand{\Specialty}{}{
		\str_use:N \l_fefudoc_th_cal_plan_explicit_specialty_str
	}
}

\cs_new:Nn \fefudoc_th_cal_plan_specialty: {
	\str_if_empty:NTF {\l_fefudoc_th_cal_plan_explicit_specialty_str}{
		\str_use:N \l_fefudoc_th_cal_plan_group_specialty_str
	}{
		\str_use:N \l_fefudoc_th_cal_plan_explicit_specialty_str
	}
}

\str_clear_new:N \l_fefudoc_th_cal_plan_approval_date_str
\NewDocumentCommand{\ApprovalDate}{m} {
	\tl_set:Ne \l_tmpa_tl {#1}
	\regex_replace_once:nnNTF {^\D*(\d{1,2})\ *\.\ *(\d{1,2})\ *\.\ *(\d+).*$} {\1\.\2\.\3\ г\.} \l_tmpa_tl {
		\str_set:NV \l_fefudoc_th_cal_plan_approval_date_str \l_tmpa_tl
	}{
		\tl_set:Nn \l_tmpa_tl {#1}
		\regex_replace_all:nnN {\~} {\c{c_space_tl}} \l_tmpa_tl
		\str_set:Ne \l_fefudoc_th_cal_plan_approval_date_str \l_tmpa_tl
	}
}

\def\tiny{\fefudoc_fonts_setsize:nn{5pt}{6pt}}
\def\scriptsize{\fefudoc_fonts_setsize:nn{7pt}{8pt}}
\def\footnotesize{\fefudoc_fonts_setsize:nn{8pt}{9pt}}
\def\small{\fefudoc_fonts_setsize:nn{9pt}{11pt}}
\def\normalsize{\fefudoc_fonts_setsize:nn{12pt}{13.5pt}}
\def\large{\fefudoc_fonts_setsize:nn{12pt}{14pt}}
\def\Large{\fefudoc_fonts_setsize:nn{14pt}{16.1pt}}
\def\LARGE{\fefudoc_fonts_setsize:nn{17.28pt}{22pt}}
\def\huge{\fefudoc_fonts_setsize:nn{20.74pt}{25pt}}
\def\Huge{\fefudoc_fonts_setsize:nn{24.88pt}{30pt}}

\UseTblrLibrary{counter}

\NewDocumentEnvironment{AssignmentPlan}{} {
	\setlength{\parindent}{\z@}%
	\normalsize
	\vspace{1em}
	\begin{center}
		\textbf{КАЛЕНДАРНЫЙ~ГРАФИК}\par
		\textbf{выполнения~выпускной~квалификационной~работы}
	\end{center}
	\int_compare:nNnT \g_fefudoc_th_cal_plan_version_int = 1 {
		\addunderlinedrow{студент & \underlinedrow[X]{\l_fefudoc_th_cal_plan_student_str}[\textit{фамилия,~имя,~отчество~(при~наличии)}]}
		\vspace{1em}
		\addunderlinedrow{\underlinedrow[X]{\fefudoc_th_cal_plan_specialty:,~\l_fefudoc_th_cal_plan_group_str}[\textit{направление~подготовки,~группа}]}
	}
	\vspace{1em}

	\begin{center}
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
			№~п/п & Наименование~этапов~ВКР & Срок~выполнения~этапов~ВКР & Примечание
}{
		\end{tblr}
	\end{center}
	\int_compare:nNnT \g_fefudoc_th_cal_plan_version_int > 1 {
		\vspace{1em}
		\addunderlinedrow[\p@]{Дата~утверждения~графика & \underlinedrow[X]{\l_fefudoc_th_cal_plan_approval_date_str}}
	}
	\vspace{2em}
	\addunderlinedrow{Руководитель~ВКР & \widerow{X}{} & \underlinedrow[5cm]{\fefudoc_fullname_to_initials_lastname:V \l_fefudoc_th_cal_plan_tutor_str}[\itshape И.~О.~Фамилия] & \widerow{X}{} & \underlinedrow[5cm]{}[\itshape подпись]}
	\vspace{2em}
	\addunderlinedrow[\z@][lc]{\widerow{\widthof{Руководитель~ВКР}}{Студент} & \widerow{X}{} & \underlinedrow[5cm]{\fefudoc_fullname_to_initials_lastname:V \l_fefudoc_th_cal_plan_student_str}[\itshape И.~О.~Фамилия] & \widerow{X}{} & \underlinedrow[5cm]{}[\itshape подпись]}
}%AssignmentPlan
\newcommand\AssignmentPlanEntry[3]{
	\\
	\int_to_arabic:n {\c@rownum - 1}. & #1 & \__fefudoc_th_cal_plan_add_dash_space:n {#2} & #3
}

\cs_new_protected:Nn \__fefudoc_th_cal_plan_add_dash_space:n {
	\group_begin:
	\tl_set:Ne \l_tmpa_tl {#1}
	\regex_replace_once:nnN {^(.*\d)\s*\-+\s*(\d.*)}{\1\ --\ \2} \l_tmpa_tl
	\tl_use:N \l_tmpa_tl
	\group_end:
}
\ExplSyntaxOff

