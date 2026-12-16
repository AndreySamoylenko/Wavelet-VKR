\ProvidesClass{details/thesisassignmentbasev1}[2026/06/24 V1.0 Андрей Чусов]
\NeedsTeXFormat{LaTeX2e}

\RequirePackage{expl3}
\ExplSyntaxOn
\bool_new:N \g_fefudoc_th_assign_onesided_bool
%\str_new:N \g_fefudoc_th_assign_type_str
\keys_define:nn {details/thesisassignmentbasev1} {
	%type.choices:nn = {bachelor, master}{\str_gset:Ne \g_fefudoc_th_assign_type_str \l_keys_choice_tl},
	oneside.bool_gset:N = \g_fefudoc_th_assign_onesided_bool,
	twoside.bool_gset_inverse:N = \g_fefudoc_th_assign_onesided_bool
}

\IfFormatAtLeastTF{2022/06/01} {
	\ProcessKeyOptions[details/thesisassignmentbasev1]
}{
	\RequirePackage{l3keys2e}
	\ProcessKeysOptions{details/thesisassignmentbasev1}
}

\if_bool:N \g_fefudoc_draught_bool \PassOptionsToClass{draft}{article} \fi:
\if_bool:N \g_fefudoc_th_assign_onesided_bool \PassOptionsToClass{oneside}{article} \else: \PassOptionsToClass{twoside}{article} \fi:

\ExplSyntaxOff
\LoadClass{article}
\RequirePackage[russian]{babel}
\babelprovide[alph=lower, Alph=upper]{russian}
\RequirePackage[paper=a4paper]{geometry}
\RequirePackage{details/fontsv1}
\RequirePackage{details/fefudocelements}
\RequirePackage{setspace}
\RequirePackage[style=ddmmyyyy,datesep=.]{datetime2}
\ExplSyntaxOn

\geometry{
	left = 3cm,
	top = 2cm,
	right = 1.5cm,
	bottom = 2cm,
	footskip = 1cm,
	mag = 1000,
	a4paper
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

\pagestyle{plain}
\pagenumbering{gobble}
\raggedbottom

\def\@parindent{\@z}

\cs_new_protected:Nn \fefudoc_th_assign_clean_date_set_str:Nn {
	\group_begin:
	\tl_set:Nn \l_tmpa_tl {#2}
	\regex_replace_all:nnN  {\~} {\c{c_space_tl}} \l_tmpa_tl
	\str_gset:Ne #1 \l_tmpa_tl
	\group_end:
}

\str_clear_new:N \l_fefudoc_th_assign_student_str
\NewDocumentCommand{\Student}{m}{
	\str_set:Ne \l_fefudoc_th_assign_student_str {#1}
	\RenewExpandableDocumentCommand{\Student}{}{\str_use:N \l_fefudoc_th_assign_student_str}
}
\str_clear_new:N \l_fefudoc_th_assign_group_str
\NewDocumentCommand{\Group}{m} {
	\str_set:Ne \l_fefudoc_th_assign_group_str {#1}
	\RenewExpandableDocumentCommand{\Group}{}{\str_use:N \l_fefudoc_th_assign_group_str}
}
\str_clear_new:N \l_fefudoc_th_assign_tutor_str
\NewDocumentCommand{\Tutor}{m}{
	\str_set:Ne \l_fefudoc_th_assign_tutor_str {#1}
	\RenewExpandableDocumentCommand{\Tutor}{}{\str_use:N \l_fefudoc_th_assign_tutor_str}
}

\msg_new:nnnn {details/thesisassignmentbasev1} {msg_cannot_extract_specialty_from_group} {Не~получается~извлечь~номер~специальности~из~номера~группы} {Укажите~специальность~явно~с~помощью~директивы~\Specialty,~например~\Specialty{01.04.02}}
\cs_new_protected:Nn \fefudoc_th_assign_getgroupspecialty:Nn {
	\group_begin:
	\tl_set:Ne \l_tmpa_tl {#2}
	\regex_replace_once:nnNTF { ^[А-Я]\s*\d+\s*\-\s*(\d+\.\d+\.\d+).*$ } {\1} \l_tmpa_tl { %Б3119-11.03.02сррд
		\str_gset:Ne #1 \l_tmpa_tl
	}{
		\msg_error:nn {details/thesisassignmentbasev1} {msg_cannot_extract_specialty_from_group}
		\str_gclear:N #1
	}
	\group_end:
}

\str_clear_new:N \l_fefudoc_th_assign_specialty_str
\tl_new:N \l_fefudoc_th_assign_specialty_tl
\tl_set:Nn \l_fefudoc_th_assign_specialty_tl {
	\str_if_empty:NT \l_fefudoc_th_assign_specialty_str {
		\fefudoc_th_assign_getgroupspecialty:Nn \l_fefudoc_th_assign_specialty_str \l_fefudoc_th_assign_group_str
	}
	\tl_gset:Ne \l_fefudoc_th_assign_specialty_tl {\str_use:N \l_fefudoc_th_assign_specialty_str}
	\str_use:N \l_fefudoc_th_assign_specialty_str
}
\NewDocumentCommand{\Specialty}{m}{
	\tl_set:Ne \l_fefudoc_th_assign_specialty_tl {#1}
	\RenewExpandableDocumentCommand{\Specialty}{}{\tl_use:N \l_fefudoc_th_assign_specialty_tl}
}

\str_clear_new:N \l_fefudoc_th_assign_date_str
\NewDocumentCommand{\AssignmentDate}{m} {
	\fefudoc_th_assign_clean_date_set_str:Nn \l_fefudoc_th_assign_date_str {#1}
}

\ExplSyntaxOff
