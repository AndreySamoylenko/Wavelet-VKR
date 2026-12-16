\ProvidesClass{fefudoc}[2026/06/23 V1.0 Андрей Чусов]
\typeout{Для документов ДВФУ.}
\NeedsTeXFormat{LaTeX2e}
\RequirePackage{expl3}
\ExplSyntaxOn
\str_clear_new:N \__fefudoc_doctype_str
\str_clear_new:N \__fefudoc_base_class_str
\str_clear_new:N \__fefudoc_doctype_description_str
\clist_clear_new:N \__fefudoc_base_options_list

\char_set_catcode_space:n {`\ }
\msg_new:nnnn {fefudoc} {msg_multiple_doctypes} {Дублирующее указание типа документа "#1"}{Тип документа \__fefudoc_doctype_str\space уже указан.}
\msg_new:nnnn {fefudoc} {msg_unknown_doctype} {Неизвестный тип документа.}{В опциях директивы \documentclass необходимо указать один из поддерживаемых типов документа. Типы перечислены в примере учебного пособия и в текстовом файле fefudoc.cls.}
\msg_new:nne {fefudoc} {msg_doctype_info} {\__fefudoc_doctype_description_str}
\msg_new:nnnn {fefudoc} {msg_todo} {Необходимо исправить \todo.}{Не исправлена задача, но убран параметр draught класса fefudoc.}
\char_set_catcode_ignore:n {`\ }

% <document_type> <base_class> <options> <description>
\cs_new:Nn \__fefudoc_setbase:nnnn {
	\DeclareOption{#1}{
		\bool_if:nF {\str_if_empty_p:N \__fefudoc_doctype_str} {
			\msg_fatal:nnn {fefudoc} {msg_multiple_doctypes} {#1}
		}
		\str_set:Nn \__fefudoc_doctype_str {#1}
		\str_set:Nn \__fefudoc_base_class_str {#2}
		\clist_set:Nn \__fefudoc_base_options_list {#3}
		\str_set:Nn \__fefudoc_doctype_description_str {#4}
	}
}
\char_set_catcode_space:n {`\ }
\__fefudoc_setbase:nnnn{report v1}{details/reportv1}{version=1}{Тип документа ДВФУ: реферат доклада, версия 1.}
\__fefudoc_setbase:nnnn{report v2}{details/reportv1}{version=2}{Тип документа ДВФУ: реферат доклада, версия 2.}
\__fefudoc_setbase:nnnn{report}{details/reportv1}{version=2}{Тип документа ДВФУ: реферат доклада, последняя версия.}
\__fefudoc_setbase:nnnn{labwork v1}{details/labworkv1}{version=1}{Тип документа ДВФУ: отчет по лабораторной работе, версия 1.}
\__fefudoc_setbase:nnnn{labwork v2}{details/labworkv1}{version=2}{Тип документа ДВФУ: отчет по лабораторной работе, версия 2.}
\__fefudoc_setbase:nnnn{labwork}{details/labworkv1}{version=2}{Тип документа ДВФУ: отчет по лабораторной работе, последняя версия.}
\__fefudoc_setbase:nnnn{master thesis v1}{details/thesisv1}{version=1,type=master}{Тип документа ДВФУ: магистерская ВКР, версия 1.}
\__fefudoc_setbase:nnnn{master thesis v2}{details/thesisv1}{version=2,type=master}{Тип документа ДВФУ: магистерская ВКР, версия 2.}
\__fefudoc_setbase:nnnn{master thesis v3}{details/thesisv1}{version=3,type=master}{Тип документа ДВФУ: магистерская ВКР, версия 3.}
\__fefudoc_setbase:nnnn{master thesis}{details/thesisv1}{version=3,type=master}{Тип документа ДВФУ: магистерская ВКР, последняя версия.}
\__fefudoc_setbase:nnnn{barchelor thesis v1}{details/thesisv1}{version=1,type=bachelor}{Тип документа ДВФУ: бакалаврская ВКР, версия 1.}
\__fefudoc_setbase:nnnn{barchelor thesis v2}{details/thesisv1}{version=2,type=bachelor}{Тип документа ДВФУ: бакалаврская ВКР, версия 2.}
\__fefudoc_setbase:nnnn{barchelor thesis}{details/thesisv1}{version=2,type=bachelor}{Тип документа ДВФУ: бакалаврская ВКР, версия 2.}
\__fefudoc_setbase:nnnn{bachelor thesis v3}{details/thesisv1}{version=3,type=bachelor}{Тип документа ДВФУ: бакалаврская ВКР, версия 3.}
\__fefudoc_setbase:nnnn{bachelor thesis}{details/thesisv1}{version=3,type=bachelor}{Тип документа ДВФУ: бакалаврская ВКР, последняя версия.}
\__fefudoc_setbase:nnnn{master thesis assignment v1}{details/thesisassignmentv1}{version=1}{Тип документа ДВФУ: задание на ВКР магистранта, версия 1.}
\__fefudoc_setbase:nnnn{barchelor thesis assignment v1}{details/thesisassignmentv1}{version=1}{Тип документа ДВФУ: задание на ВКР бакалавра, версия 1.}
\__fefudoc_setbase:nnnn{master thesis assignment v2}{details/thesisassignmentv2}{version=2}{Тип документа ДВФУ: задание на ВКР магистранта, версия 2.}
\__fefudoc_setbase:nnnn{barchelor thesis assignment v2}{details/thesisassignmentv2}{version=2}{Тип документа ДВФУ: задание на ВКР бакалавра, версия 2.}
\__fefudoc_setbase:nnnn{master thesis assignment v3}{details/thesisassignmentv2}{version=3}{Тип документа ДВФУ: задание на ВКР магистранта, версия 2.}
\__fefudoc_setbase:nnnn{barchelor thesis assignment v3}{details/thesisassignmentv2}{version=3}{Тип документа ДВФУ: задание на ВКР бакалавра, версия 2.}
\__fefudoc_setbase:nnnn{master thesis assignment}{details/thesisassignmentv2}{version=3}{Тип документа ДВФУ: задание на ВКР магистранта, последняя версия.}
\__fefudoc_setbase:nnnn{barchelor thesis assignment}{details/thesisassignmentv2}{version=3}{Тип документа ДВФУ: задание на ВКР бакалавра, последняя версия.}
\__fefudoc_setbase:nnnn{thesis calendar plan v1}{details/thesiscalendarplanv1}{version=1}{Тип документа ДВФУ: календарный график выполнения ВКР, версия 1.}
\__fefudoc_setbase:nnnn{thesis calendar plan v2}{details/thesiscalendarplanv1}{version=2}{Тип документа ДВФУ: календарный график выполнения ВКР, версия 2.}
\__fefudoc_setbase:nnnn{thesis calendar plan}{details/thesiscalendarplanv1}{version=2}{Тип документа ДВФУ: календарный график выполнения ВКР, последняя версия.}
\__fefudoc_setbase:nnnn{master thesis review v1}{details/thesisreviewv1}{version=1,type=master}{Тип документа ДВФУ: отзыв на ВКР магистранта, версия 1.}
\__fefudoc_setbase:nnnn{barchelor thesis review v1}{details/thesisreviewv1}{version=1,type=bachelor}{Тип документа ДВФУ: отзыв на ВКР бакалавра, версия 1.}
\__fefudoc_setbase:nnnn{master thesis review v2}{details/thesisreviewv1}{version=2,type=master}{Тип документа ДВФУ: отзыв на ВКР магистранта, версия 2.}
\__fefudoc_setbase:nnnn{barchelor thesis review v2}{details/thesisreviewv1}{version=2,type=bachelor}{Тип документа ДВФУ: отзыв на ВКР бакалавра, версия 2.}
\__fefudoc_setbase:nnnn{master thesis review}{details/thesisreviewv1}{version=2,type=master}{Тип документа ДВФУ: отзыв на ВКР магистранта, последняя версия.}
\__fefudoc_setbase:nnnn{barchelor thesis review}{details/thesisreviewv1}{version=2,type=bachelor}{Тип документа ДВФУ: отзыв на ВКР бакалавра, последняя версия.}
\__fefudoc_setbase:nnnn{workbook v1}{details/workbook}{version=1}{Тип документа ДВФУ: учебное пособие ДВФУ, версия 1.}
\__fefudoc_setbase:nnnn{workbook v2}{details/workbook}{version=2}{Тип документа ДВФУ: учебное пособие ДВФУ, версия 2.}
\__fefudoc_setbase:nnnn{workbook v3}{details/workbook}{version=3}{Тип документа ДВФУ: учебное пособие ДВФУ, версия 3.}
\__fefudoc_setbase:nnnn{workbook}{details/workbook}{version=3}{Тип документа ДВФУ: учебное пособие ДВФУ, последняя версия.}
\__fefudoc_setbase:nnnn{practicum v1}{details/practicumv1}{version=1}{Тип документа ДВФУ: практикум ДВФУ, версия 1.}
\__fefudoc_setbase:nnnn{practicum v2}{details/practicumv1}{version=2}{Тип документа ДВФУ: практикум ДВФУ, версия 2.}
\__fefudoc_setbase:nnnn{practicum}{details/practicumv1}{version=2}{Тип документа ДВФУ: практикум ДВФУ, последняя версия.}
\char_set_catcode_ignore:n {`\ }

\bool_new:N \__fefudoc_hyphen_bool
\DeclareOption{hyphen}{\bool_set_true:N \__fefudoc_hyphen_bool}

\bool_new:N \g_fefudoc_draught_bool
\DeclareOption{draught}{\bool_set_true:N \g_fefudoc_draught_bool}
\DeclareOption{draft}{\bool_set_true:N \g_fefudoc_draught_bool}
\DeclareOption{final}{\bool_set_false:N \g_fefudoc_draught_bool}

\ProcessOptions
\str_if_empty:NT \__fefudoc_doctype_str {
	\msg_fatal:nn {fefudoc} {msg_unknown_doctype}
}
\msg_info:nn {fefudoc} {msg_doctype_info}
\LoadClass[\__fefudoc_base_options_list]{\__fefudoc_base_class_str}

\RequirePackage{xcolor}
\RequirePackage{soul}
\RequirePackage{stackengine}
\RequirePackage{csquotes}
\RequirePackage{letltxmacro}
\MakeOuterQuote{"}
\RequirePackage{perpage}
\MakePerPage{footnote} %make numbering of footnotes page-specific
\RequirePackage{hyphsubst}

\hbadness=10000

\bool_if:NF \__fefudoc_hyphen_bool {\HyphSubstLet{english}{nohyphenation}\HyphSubstLet{russian}{nohyphenation}\sloppy}

\NewDocumentCommand{\todo}{om} {
	\bool_if:NTF \g_fefudoc_draught_bool {
		{
			\color{red!60!black} #2
			\IfValueT {#1} {
				{\itshape \space (#1)}
			}
		}
	}{
		\msg_error:nn {fefudoc} {msg_todo}
	}
}

\DeclareExpandableDocumentCommand{\quot}{m} {«#1»}
\ExplSyntaxOff

\def\eminnershape{\bfseries}

