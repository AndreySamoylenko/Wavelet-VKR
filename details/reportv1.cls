\ProvidesClass{details/reportv1}[2026/26/07 V1.3 Андрей Чусов]
\NeedsTeXFormat{LaTeX2e}
\ExplSyntaxOn
\RequirePackage{expl3}
\int_zero_new:N \g_fefudoc_rep_version_int
\keys_define:nn {details/reportv1} {
	version.int_set:N=\g_fefudoc_rep_version_int
}
\bool_if:NT \g_fefudoc_draught_bool {
	\PassOptionsToClass{draft}{article}
}
\IfFormatAtLeastTF {2022/06/01} {
	\ProcessKeyOptions[details/reportv1]
}{
	\RequirePackage{l3keys2e}
	\ProcessKeysOptions{details/reportv1}
}
\LoadClass[oneside]{article}
\RequirePackage[version=\g_fefudoc_rep_version_int]{details/smallworks}
\RequirePackage{details/decode_specialty}
\RequirePackage{details/contractions}

\char_set_catcode_space:n {`\ }
\msg_new:nnnn {details/reportv1} {msg_invalid_program_type} {Неверный код "#1" образовательной программы.} {Используйте "b" для бакалавриата, "s" для специалитета  и "m" для магистратуры. См. учебное пособие.}
\msg_new:nnnn {details/reportv1} {msg_no_specialty} {Не указан код специальности.} {Не удалось извлечь код из номера группы, и код не указан явно с помощью директивы \specialty. См. учебное пособие.}
\msg_new:nnnn {details/reportv1} {msg_no_program_type} {Не указана образовательная программа.} {Из кода специальности не удалось извлечь информацию об уровне образовательной программы, и она не была указана директивой \program. См. учебное пособие.}
\msg_new:nnnn {details/reportv1} {msg_no_specialty_description} {Не указано наименование специальности.} {Наименование специальности не удалось получить из кода, и это наименование не указано явно с помощью директивы \specialty. См. учебное пособие.}
\char_set_catcode_ignore:n {`\ }

\str_clear_new:N \l_fefudoc_rep_group_str
\str_clear_new:N \l_fefudoc_rep_author_str
\RenewDocumentCommand{\author}{mm} {
	\str_set:Ne \l_fefudoc_rep_group_str {#1}
	\str_set:Ne \l_fefudoc_rep_author_str {#2}
}
\str_clear_new:N \l_fefudoc_rep_discipline_str
\NewDocumentCommand{\discipline} {m} {
	\str_set:Ne \l_fefudoc_rep_discipline_str {#1}
}
\str_clear_new:N \l_fefudoc_rep_location_str
\NewDocumentCommand{\location}{m} {
	\str_set:Ne \l_fefudoc_rep_location_str {#1}
}
\str_clear_new:N \l_fefudoc_rep_specialty_str
\str_clear_new:N \l_fefudoc_rep_specialty_description_str
%\specialty{12.34.56}[Description]
\NewDocumentCommand{\specialty}{mo} {
	\str_set:Ne \l_fefudoc_rep_specialty_str {#1}
	\IfValueT {#2} {
		\str_set:Ne \l_fefudoc_rep_specialty_description_str {#2}
	}
}
\str_clear_new:N \l_fefudoc_rep_profile_str
\NewDocumentCommand{\profile}{m} {
	\str_set:Ne \l_fefudoc_rep_profile_str {#1}
}
\str_clear_new:N \l_fefudoc_rep_program_type_str %b for bachelor, m for master, s for specialist
\str_clear_new:N \l_fefudoc_rep_program_name_str
\NewDocumentCommand{\program}{om} {
	\IfValueT {#1} {
		\str_set:Ne \l_tmpa_str {#1}
		\str_set:Ne \l_fefudoc_rep_program_type_str {
			\str_case:NnF \l_tmpa_str {
				{b}{b} {B}{b} {m}{m} {M}{m} {s}{s} {S}{s}
			}{\msg_error:nnn {details/reportv1} {msg_invalid_program_type} {#1}}
		}
	}
	\str_set:Ne \l_fefudoc_rep_program_name_str {#2}
}
\str_clear_new:N \l_fefudoc_rep_teacher_str
\str_clear_new:N \l_fefudoc_rep_teacher_degree_str
\str_clear_new:N \l_fefudoc_rep_teacher_rank_str
\str_clear_new:N \l_fefudoc_rep_teacher_employment_str
\NewDocumentCommand{\teacher}{mmmm} {
	\str_set:Ne \l_fefudoc_rep_teacher_degree_str {#1}
	\str_set:Ne \l_fefudoc_rep_teacher_rank_str {#2}
	\str_set:Ne \l_fefudoc_rep_teacher_employment_str {#3}
	\str_set:Ne \l_fefudoc_rep_teacher_str {#4}
}
\AtBeginDocument {
	\__fefudoc_sw_ensure_specialty_code:NVF \l_fefudoc_rep_specialty_str \l_fefudoc_rep_group_str {
		\msg_warning:nn {details/reportv1} {msg_no_specialty}
	}
	\__fefudoc_sw_ensure_program_type:NVF \l_fefudoc_rep_program_type_str \l_fefudoc_rep_specialty_str {
		\msg_warning:nn {details/reportv1} {msg_no_program_type}
	}
	\__fefudoc_sw_ensure_specialty_description:NVVF \l_fefudoc_rep_specialty_description_str \l_fefudoc_rep_specialty_str  \l_fefudoc_rep_program_type_str {
		\msg_warning:nn {details/reportv1} {msg_no_specialty_description}
	}
}
\NewDocumentCommand{\frontpage}{}
{
	\normalsize
	\group_begin:
	\@topblock
	\parindent\z@
	\vspace{3em}

	\begin{center}
		\textbf{РЕФЕРАТ}\par
		\vspace{1em}
		по~дисциплине~\quot{\l_fefudoc_rep_discipline_str} \\
		направление~
		\str_if_empty:NTF \l_fefudoc_rep_specialty_str {\todo{Не~указан~код~специальности}} {\l_fefudoc_rep_specialty_str}~
		\str_if_empty:NTF \l_fefudoc_rep_specialty_description_str {\todo{Не~указана~расшифровка~специальности}} {«\l_fefudoc_rep_specialty_description_str»}\par
		\str_if_empty:NF \l_fefudoc_rep_profile_str {
			профиль~«\l_fefudoc_rep_profile_str»\par
		}
		\str_if_empty:NF \l_fefudoc_rep_program_name_str {
			\vspace{1em}
			образовательная\ программа~
			\str_case:NnF \l_fefudoc_rep_program_type_str {
				{b}{бакалавриата}
				{m}{магистратуры}
				{s}{специалитета}
			}{\todo{не\ указан\ тип\ образовательной\ программы}}
			\space\l_fefudoc_rep_program_name_str\par
		}
		\vspace{1em}
		на\ тему\ \textbf{«\@title»}
	\end{center}

	\vspace{4em}
	\hfill
	\begin{minipage}{\widthof{Выполнил\ студент\ гр.\ \l_fefudoc_rep_group_str}}
		\raggedleft
		Выполнил\ студент\ гр.\ \l_fefudoc_rep_group_str
		\addunderlinedrow[\p@]{\underlinedrow[X]{}[\itshape (подпись)] & \fefudoc_fullname_to_initials_lastname:V \l_fefudoc_rep_author_str}
		\vspace{1em}
		Проверил\ \fefudoc_sw_make_short_titles:VVV \l_fefudoc_rep_teacher_degree_str \l_fefudoc_rep_teacher_rank_str \l_fefudoc_rep_teacher_employment_str
		\addunderlinedrow[\p@]{\underlinedrow[X]{} & \fefudoc_fullname_to_initials_lastname:V \l_fefudoc_rep_teacher_str}
		\addunderlinedrow{\underlinedrow[X]{}[\textit{(оценка)}]}
	\end{minipage}

	\vspace*{\fill}
	\begin{center}
	\l_fefudoc_rep_location_str\par
	\the\year
	\end{center}
	\group_end:

	\pagebreak
}

\ExplSyntaxOff

