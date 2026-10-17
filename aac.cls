\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{aac}[2024/05/07]

\typeout{}
\typeout{---------------------------------------------------------------}
\typeout{ +---+ Estilo AAC (aac.cls)                           	   		}
\typeout{ +---+      versão 1.0, julho de 2024                         	}
\typeout{ * Modificado a partir de 'article.cls'                       	}
\typeout{ * Criado para escrever Regulamentos e relatórios             	}
\typeout{                                                              	}
\typeout{ AUTOR: Ivo Frazão (ivo.frazao@outlook.pt)                    	}
\typeout{---------------------------------------------------------------}
\typeout{}

% Certain options are not handled here but are passed on to article.cls
% by \PassOptionToClass.

\DeclareOption{fleqn}
	{\PassOptionsToClass{fleqn}{report} }
\DeclareOption{leqno}
	{\PassOptionsToClass{leqno}{report} }
\DeclareOption{openbib}
	{\PassOptionsToClass{openbib}{report} }
\DeclareOption{draft}
	{\PassOptionsToClass{draft}{report} }
\DeclareOption{final}
	{\PassOptionsToClass{final}{report} }
\DeclareOption{openright}
	{\PassOptionsToClass{openright}{report} }
\DeclareOption{openany}
	{\PassOptionsToClass{openany}{report} }
\DeclareOption{10pt}
	{\PassOptionsToClass{10pt}{report} }
\DeclareOption{11pt}
	{\PassOptionsToClass{11pt}{report} }
\DeclareOption{12pt}
	{\PassOptionsToClass{12pt}{report} }
\DeclareOption{oneside}
	{\PassOptionsToClass{oneside}{report} }
\DeclareOption{twoside}
	{\PassOptionsToClass{twoside}{report} }
\DeclareOption{titlepage}
	{\PassOptionsToClass{titlepage}{report} }
\DeclareOption{notitlepage}
	{\PassOptionsToClass{notitlepage}{report} }
%\DeclareOption{onecolumn}
%    {\PassOptionsToClass{onecolumn}{report}}

% Invalid options - normally used in article.cls and others, but not here:
% \DeclareOption{twocolumn}
%    {\ClassWarning{aac}{Option 'twocolumn' superfluous.  Ignored.}}

% ======================================================================
% # Custom Options
% ======================================================================
\newif\if@UseNotary
\@UseNotaryfalse
\DeclareOption{notary}{
	\@UseNotarytrue
}

\ProcessOptions\relax
\if@UseNotary
	
\else
	\PassOptionsToClass{twocolumn}{report}
\fi
    \PassOptionsToClass{onecolumn}{report}
\LoadClass[]{report}

\RequirePackage{ifthen}
\RequirePackage{graphicx}
\RequirePackage{helvet}
\RequirePackage{etoolbox}
\RequirePackage{import}

% ======================================================================
% # Special internal Commands
% ======================================================================
% Create a command to be used for default arguments.
\newcommand*{\th@DefArg}{aWfdRvV11f66GL00K5}

% Now create a command to check for the default argument, and call the
% command [in the first arg] appropriately.  Used for section heading
% commands.

\newcommand{\th@ExecChkOptArg}[3]{
\ifthenelse{\equal{\th@DefArg}{#2}}{
	#1{#3}
	}{
	#1[#2]{#3}}
}
\newcommand{\th@StoreIn}[2]{ \gdef#1{#2} }

% ======================================================================
% # Documento - Design
% ======================================================================
\if@UseNotary
	\RequirePackage[
		a4paper,
		left=3cm,   % Margem esquerda
		right=3cm,  % Margem direita
		top=2.5cm,       % Margem superior aumentada para acomodar o cabeçalho
		bottom=2.5cm, 	% Margem inferior
		headsep=0pt,     % Aumenta o espaço entre o cabeçalho e o texto
		footskip=0pt,    % Espaço entre o texto e o rodapé
		centering,         % Centraliza o texto na página
		headheight=0pt,
		% showframe
	]{geometry}
\else
	\RequirePackage[
		a4paper,
		left=1.27cm,   % Margem esquerda
		right=1.27cm,  % Margem direita
		top=2.8cm,       % Margem superior aumentada para acomodar o cabeçalho
		bottom=2cm, 	% Margem inferior
		headsep=5pt,     % Aumenta o espaço entre o cabeçalho e o texto
		footskip=35pt,    % Espaço entre o texto e o rodapé
		centering,         % Centraliza o texto na página
		headheight=50pt,
		% showframe
	]{geometry}
\fi
\sloppy
\setlength{\columnsep}{2em}

\RequirePackage{setspace}
\setstretch{1.4}
\setlength{\parskip}{0.4em}

\setlength{\belowdisplayskip}{0pt}
\setlength{\belowdisplayshortskip}{0pt}
\setlength{\abovedisplayskip}{0pt}
\setlength{\abovedisplayshortskip}{0pt}
\g@addto@macro{\normalsize}{%
	\setlength{\abovedisplayskip}{0pt}
	\setlength{\abovedisplayshortskip}{0pt}
	\setlength{\belowdisplayskip}{0pt}
	\setlength{\belowdisplayshortskip}{0pt}
}

\RequirePackage{fontspec}
% \setmainfont{Times New Roman}

\renewcommand{\emph}{\textit}
\setcounter{secnumdepth} {4}

\RequirePackage{iftex}
\ifPDFTeX
   \usepackage[utf8]{inputenc}
   \usepackage[T1]{fontenc}
   \usepackage{lmodern}
\else
   \ifXeTeX
	 \usepackage{fontspec}
   \else
		\usepackage{luatextra}
		\setmainfont{Poppins}[
			Extension 		= .ttf,
			Path			= ./resources/,
			BoldFont    	= *-SemiBold,
			ItalicFont  	= *-LightItalic,
			BoldItalicFont 	= *-SemiBoldItalic,
		]

		\newfontfamily\poppinsregular{Poppins-Regular}[
			Extension       = .ttf,
			Path            = ./resources/,
			BoldFont    	= *-SemiBold,
		]
   \fi
   \defaultfontfeatures{Ligatures=TeX}
\fi

% ======================================================================
% # Página de Capa - Comandos
% ======================================================================
% Título do Documento - Obrigatório
\renewcommand*{\title}[1]{\th@StoreIn{\th@title}{#1}}
\newcommand*{\th@title}{
	\ClassError{aac}{
		É preciso introduzir o título do documento}
	{Use the \protect\title{} command in the preamble.}
}

% Logótipos do cabeçalho - Opcionais (defina os caminhos em config.tex)
% Deixe um deles vazio para usar apenas um logótipo (fica alinhado à direita).
\newcommand*{\headerlogoone}[1]{\th@StoreIn{\th@logoone}{#1}}
\newcommand*{\th@logoone}{}
\newcommand*{\headerlogotwo}[1]{\th@StoreIn{\th@logotwo}{#1}}
\newcommand*{\th@logotwo}{}

% Subtítulo do Documento - Opcional
\newcommand*{\subtitle}[1]{\th@StoreIn{\th@subtitle}{#1}}
\newcommand*{\th@subtitle}{}

% Título apresentado na capa - Opcional (por omissão usa \title)
\newcommand*{\covertitle}[1]{\th@StoreIn{\th@covertitle}{#1}}
\newcommand*{\th@covertitle}{\th@title}

% Número de colunas do corpo - Opcional: \setcolumns{1} ou \setcolumns{2}
% Vazio => mantém o valor por omissão da classe (2 colunas).
% (A aplicação é feita no fim da classe, via \AtEndOfClass, para correr
%  depois dos hooks \AtBeginDocument dos pacotes, ex.: fmtcount/\fmtord.)
\newcommand*{\aac@columns}{}
\newcommand*{\setcolumns}[1]{\renewcommand*{\aac@columns}{#1}}

% ======================================================================
% # Cabeçalho e Capa - Texto Fixo
% ======================================================================
% Denominação da estrutura (texto fixo do cabeçalho)
\newcommand{\aacwordmark}{Secção de Desportos Náuticos da AAC}

% Distinções honoríficas da AAC (texto fixo do cabeçalho)
\newcommand{\aacdistinctions}{%
	Comendador da Ordem Militar de Cristo e da Ordem Militar de Sant’iago de Espada\\
	Membro Honorário da Ordem do Infante D. Henrique\\
	Membro Honorário da Ordem da Liberdade\\
	Medalha de Mérito Cultural\\
	Medalha de Ouro da Cidade de Coimbra\\
	Medalha Honorífica da Universidade de Coimbra\\
	Troféu Olímpico do Comité Olímpico Português\\
	Instituição de Utilidade Pública%
}

% Logótipos do cabeçalho (renderiza 0, 1 ou 2 logótipos; alinhado à direita)
\newcommand{\aacheaderlogos}[1]{%
	\ifdefempty{\th@logoone}{%
		\ifdefempty{\th@logotwo}{}{\includegraphics[height=#1]{\th@logotwo}}%
	}{%
		\includegraphics[height=#1]{\th@logoone}%
		\ifdefempty{\th@logotwo}{}{\hspace{0.4em}\includegraphics[height=#1]{\th@logotwo}}%
	}%
}

% ======================================================================
% # Página de Capa - Layout
% ======================================================================
\newcommand{\makecover}{%
	\begin{titlepage}
		\thispagestyle{empty}%
		% ---- Cabeçalho fixo ----
		\noindent
		\begin{minipage}[t]{\dimexpr\textwidth-4.8cm\relax}%
			{\fontsize{14pt}{18pt}\selectfont\poppinsregular\bfseries \aacwordmark\par}%
			\vspace{0.8em}%
			{\fontsize{7pt}{9pt}\selectfont\poppinsregular \aacdistinctions\par}%
		\end{minipage}%
		\hfill
		\begin{minipage}[t]{4.6cm}%
			\vspace{0pt}%
			\begin{flushright}%
				\aacheaderlogos{1.4cm}%
			\end{flushright}%
		\end{minipage}%
		\par\vspace{0.8em}%
		% ---- Título ----
		\vspace*{\fill}%
		\begin{center}%
			\poppinsregular\bfseries
			{\fontsize{50pt}{56pt}\selectfont \th@covertitle\par}%
			\ifdefempty{\th@subtitle}{}{%
				\vspace{1.2em}%
				{\fontsize{26pt}{32pt}\selectfont\mdseries \th@subtitle\par}%
			}%
		\end{center}%
		\vspace*{\fill}%
	\end{titlepage}%
}

% ======================================================================
% # Sections - Design
% ======================================================================
\RequirePackage[
	pagestyles,
	newlinetospace,
	newparttoc
]{titlesec}
\RequirePackage{fancyhdr}
\RequirePackage[titles]{tocloft}
\RequirePackage{changepage}
\RequirePackage{alphalph}
\RequirePackage{enumitem}
\RequirePackage{refcount}
\RequirePackage{layout}
\RequirePackage[
	hidelinks
	]{hyperref}
\RequirePackage{fmtcount}

\RequirePackage{babel}
\newcommand{\paragraphname}{Artigo}
\newcommand{\sectionname}{Secção}
\newcommand{\subsectionname}{Subsecção}
\newcommand{\subsubsectionname}{Divisão}
\addto\extrasportuguese{%
  \def\contentsname{Índice}
  \def\partname{Título}
  \def\partautorefname{título}
  \def\chaptername{Capítulo}
  \def\chapterautorefname{capítulo}
  \def\sectionname{Secção}
  \def\sectionautorefname{secção}
  \def\subsectionname{Subsecção}
  \def\subsectionautorefname{subsecção}
  \def\subsubsectionname{Divisão}
  \def\subsubsectionautorefname{divisão}
  \def\paragraphname{Artigo}%
  \def\paragraphautorefname{artigo}%
  \def\appendixname{Anexo}%
  \def\appendixautorefname{anexo}%
}

% PART
\renewcommand{\thepart}{\Roman{part}}
\titleclass{\part}{straight}
\preto{\part}{
	%\clearpage
	\ifnumgreater{\value{part}}{0}{\clearpage}{}
}
\titleformat{\part}
	[display]
	{\filcenter\fontsize{15pt}{0pt}\selectfont}
	{\bfseries \partname\space\thepart}
	{0pt}
	{\poppinsregular}
\titlespacing{\part}	% Set the spacing around the title
	{0pt}					% Left
	{0pt}					% Above
	{15pt}					% Below

% CHAPTER
\renewcommand{\thechapter}{\Roman{chapter}}
\titleclass{\chapter}{straight}
\titleformat{\chapter}
	[display]
	{\filcenter\fontsize{14pt}{0pt}\selectfont}
	{\bfseries\@chapapp\space\thechapter}
	{0pt}
	{\poppinsregular}
\titlespacing{\chapter}	    % Set the spacing around the title
	{0pt}					% Left
	{10pt}					% Above
	{10pt}					% Below
\counterwithin*{chapter}{part}

% SECTION
\renewcommand{\thesection}{\Roman{section}}
\titleformat{\section}
	[display]
	{\filcenter\fontsize{13pt}{0pt}\selectfont}
	{\bfseries \sectionname\space\thesection}
	{0pt}
	{\poppinsregular}
\titlespacing{\section}	    % Set the spacing around the title
	{0pt}					% Left
	{10pt}					% Above
	{10pt}					% Below
\counterwithin*{section}{chapter}

% SUBSECTION
\renewcommand{\thesubsection}{\Roman{subsection}}
\titleformat{\subsection}
	[display]
	{\filcenter\fontsize{12pt}{0pt}\selectfont}
	{\bfseries \subsectionname\space\thesubsection}
	{0pt}
	{\poppinsregular}
\titlespacing{\part}	% Set the spacing around the title
	{0pt}					% Left
	{10pt}					% Above
	{10pt}					% Below
\counterwithin*{subsection}{section}

% SUBSUBSECTION
\renewcommand{\thesubsubsection}{\Roman{subsubsection}}
\titleformat{\subsubsection} 	% command
	[display]						% shape
	{\filcenter\fontsize{11pt}{0pt}\selectfont} 	% format
	{\bfseries \subsubsectionname\space\thesubsubsection}		% label
	{0pt}							% Spacing between label and title
	{}								% before code
\titlespacing{\subsubsection}	% Set the spacing around the title
	{0pt}					% Left
	{10pt}					% Above
	{10pt}					% Below
\counterwithin*{subsubsection}{subsection}

% PARAGRAPH
\renewcommand{\theparagraph}{\ordinal{paragraph}}
\titleformat{\paragraph}
	[display]
	{\filcenter\fontsize{10pt}{0pt}\selectfont}
	{\mbox{\bfseries\paragraphname\space\theparagraph}}
	{0pt}
	{\poppinsregular}
\titlespacing{\paragraph}	% Set the spacing around the title
	{0pt}					% Left
	{1.5em}					% Above
	{0pt}					% Below
% Never restart paragraph counter
\counterwithout*{paragraph}{part}
\counterwithout*{paragraph}{section}
\counterwithout*{paragraph}{subsection}
\counterwithout*{paragraph}{subsubsection}

% ======================================================================
% # Table of Contents
% ======================================================================
\setcounter{tocdepth}{5}
% PART
\renewcommand{\cftpartfont}{\bfseries}
\renewcommand{\cftpartleader}{\cftdotfill{\cftdotsep}}
\setlength{\cftpartindent}{0em}
\renewcommand{\cftpartpresnum}{\partname\space}
\setlength{\cftpartnumwidth}{5em}
\setlength{\cftbeforepartskip}{0em}
% CHAPTER
\renewcommand{\cftchapfont}{\normalfont}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\setlength{\cftchapindent}{1em}
\renewcommand{\cftchappresnum}{\@chapapp\space}
\renewcommand{\cftchappagefont}{\normalfont}
\setlength{\cftchapnumwidth}{6em}
\setlength{\cftbeforechapskip}{0em}
% SECTION
\renewcommand{\cftsecfont}{\normalfont}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
\setlength{\cftsecindent}{2em}
\renewcommand{\cftsecpresnum}{\sectionname\space}
\setlength{\cftsecnumwidth}{6em}
% SUBSECTION
\renewcommand{\cftsubsecfont}{\normalfont}
\renewcommand{\cftsubsecleader}{\cftdotfill{\cftdotsep}}
\setlength{\cftsubsecindent}{3em}
\renewcommand{\cftsubsecpresnum}{\subsectionname\space}
\setlength{\cftsubsecnumwidth}{7em}
% SUBSUBSECTION
\renewcommand{\cftsubsubsecfont}{\normalfont}
\renewcommand{\cftsubsubsecleader}{\cftdotfill{\cftdotsep}}
\setlength{\cftsubsubsecindent}{4em}
\renewcommand{\cftsubsubsecpresnum}{\subsubsectionname\space}
\setlength{\cftsubsubsecnumwidth}{6em}
% PARAGRAPH
\renewcommand{\cftparafont}{\normalfont}
\renewcommand{\cftparaleader}{\cftdotfill{\cftdotsep}}
\setlength{\cftparaindent}{5em}
\renewcommand{\cftparapresnum}{\paragraphname\space}
\setlength{\cftparanumwidth}{7em}

% ======================================================================
% # Appendix
% ======================================================================
\let\oldappendix\appendix
\renewcommand{\appendix}{
	\onecolumn
	\newcounter{appendix}
	\preto{\part}{
		\addtocounter{appendix}{1}
	}
	\renewcommand{\thepart}{\Roman{appendix}}
	\titleformat{\part}
		[display]
		{\filcenter\fontsize{15pt}{0pt}\selectfont}
		{\bfseries\appendixname\space\thepart}
		{0pt}
		{\poppinsregular}
	\addtocontents{toc}{\def\protect\cftpartpresnum{\appendixname{}\space}}
	\oldappendix
}

% ======================================================================
% # Headers and Footers
% ======================================================================
\newcommand{\hsc}[1]{{\footnotesize\MakeUppercase{#1}}}

\def\@@top@skip{\dimexpr(\voffset+\topmargin+\headheight+\headsep)\relax}
\def\@@bottom@skip{\dimexpr(\paperheight-\@@top@skip-\textheight)\relax}
\def\@@top@height{2.0cm}
\def\@@bottom@height{6cm}

% Configurações do cabeçalho
\newcommand*\headertitle{}
\let\origpart\part
\renewcommand*{\part}[2][]{%
	\ifx\\#1\\% optional argument not present?
		\origpart{#2}%
		\renewcommand*\headertitle{#2}%
	\else
		\origpart[#1]{#2}%
		\renewcommand*\headertitle{#1}%
	\fi
}

\fancypagestyle{titlepage}
{
	\fancyhf{}  % Limpa o cabeçalho e o rodapé

	\fancyhead[L]{
	  \begin{minipage}{\dimexpr \textwidth-3cm\relax} % Ajusta a largura para dar espaço para imagem
		\fontsize{14pt}{18pt}\selectfont\poppinsregular Associação Académica de Coimbra\\
		\fontsize{7pt}{7pt}\selectfont\poppinsregular
		Comendador da Ordem Militar de Cristo e da Ordem Militar de Sant’iago de Espada
		\fontsize{7pt}{7pt}\selectfont\poppinsregular Membro Honorário da Ordem do Infante D.Henrique
		\fontsize{7pt}{7pt}\selectfont\poppinsregular Membro Honorário da Ordem da Liberdade
		\fontsize{7pt}{7pt}\selectfont\poppinsregular Medalha de Mérito Cultural
		\fontsize{7pt}{7pt}\selectfont\poppinsregular Medalha de Ouro da Cidade de Coimbra
		\fontsize{7pt}{7pt}\selectfont\poppinsregular Medalha Honorífica da Universidade de Coimbra
		\fontsize{7pt}{7pt}\selectfont\poppinsregular Troféu Olímpico do Comité Olímpico Português
		\fontsize{7pt}{7pt}\selectfont\poppinsregular Instituição de Utilidade Pública
		\end{minipage}%
	  \hfill
	  \begin{minipage}{3cm}
		\begin{flushright}%
			\aacheaderlogos{1.1cm}%
		\end{flushright}%
	  \end{minipage}
	  \renewcommand{\headrulewidth}{0.1pt}  % Linha do cabeçalho
	  \vspace{-1em} % Move a linha do cabeçalho para cima em 1em
	}
	\fancyheadoffset[L]{1em\relax}
	\fancyheadoffset[R]{-1em\relax}
	\fancyfootoffset[L]{1em\relax}
	\fancyfootoffset[R]{-1em\relax}
}

\fancypagestyle{aac}
{
	\fancyhf{}  % Limpa o cabeçalho e o rodapé

	\fancyhead[L]{
	  \begin{minipage}{\dimexpr \textwidth-3cm\relax} % Ajusta a largura para permitir espaço para a imagem
		\fontsize{14pt}{18pt}\selectfont\poppinsregular
		Regulamento Interno da Secção de \\
		Desportos Náuticos da AAC
		\fontsize{12pt}{18pt}\selectfont \textbf\headertitle    \end{minipage}%
	  \hfill
	  \begin{minipage}{3cm}
		\begin{flushright}
			\aacheaderlogos{1.1cm}%
		  \end{flushright}
	  \end{minipage}
	}
	\fancyheadoffset[L]{1em\relax}
	\fancyheadoffset[R]{-1em\relax}
	\fancyfootoffset[L]{1em\relax}
	\fancyfootoffset[R]{-1em\relax}
	\renewcommand{\headrulewidth}{0pt}  % Linha do cabeçalho

	% Configurações do rodapé
	\renewcommand{\footrulewidth}{0.1pt}  % Linha do rodapé
	\fancyfoot[C]{%
		\makebox[\textwidth][s]{%  % Cria uma caixa que se estende pela largura do texto
			\fontsize{9pt}{11pt}\selectfont%  % Define o tamanho da fonte para 9pt e a altura da linha para 11pt
			\hspace*{-\dimexpr\parindent+\leftskip}%  % Remove o recuo à esquerda
			Rua Padre António Vieira, S/N, 3000-315, Coimbra%
			\hfill
			\href{tel:239810023}{239 810 023}%
			%
			\hfill
			\href{mailto:geral@aac-nauticos.com}{geral@aac-nauticos.com}%
			\hfill
			\href{https://aac-nauticos.com/}{aac-nauticos.com}%
			\hspace*{-\rightskip}%  % Remove o recuo à direita
			\hfill
			\thepage  % Inclui o número da página
		}%
	}
}

\pagestyle{aac}

% ======================================================================
% # Marca de água
% ======================================================================
\newcommand*{\watermarktext}[1]{\th@StoreIn{\th@watermarktext}{#1}}
\newcommand*{\th@watermarktext}

\ifstrempty{\th@watermarktext}
	{}
	{
		\usepackage{background}
		\backgroundsetup{
			scale=8,       % Tamanho do texto
			color=red,     % Cor do texto
			opacity=0.1,   % Transparência do texto
			angle=45,      % Ângulo de rotação do texto
			position=current page.center, % Posição da marca de água
			contents={\th@watermarktext}  % Conteúdo da marca de água
		}
	}

% ======================================================================
% # Configurações gerais
% ======================================================================
\def\enumalphalphcnt#1{\expandafter\@enumalphalphcnt\csname c@#1\endcsname}
\def\@enumalphalphcnt#1{\alphalph{#1}}
\AddEnumerateCounter{\enumalphalphcnt}{\@enumalphalphcnt}{aa}

\newcounter{countitems}
\newcounter{nextenumeratecount}
\newcounter{enumeratedepth}
\newcommand{\setupcountitems}{%
	\stepcounter{nextenumeratecount}%
	\setcounter{countitems}{0}%
}
\newcommand{\computecountitems}{%
	\edef\@currentlabel{\number\c@countitems}%
	\label{\arabic{part}.\arabic{chapter}.\arabic{section}.
	\arabic{subsection}.\arabic{subsubsection}.\arabic{paragraph}.countitems@
	\number\numexpr\value{nextenumeratecount}-1\relax}%
}
\newcommand{\currentenumeratecount}{%
	\getrefnumber{\arabic{part}.\arabic{chapter}.\arabic{section}.
	\arabic{subsection}.\arabic{subsubsection}.\arabic{paragraph}.countitems@
	\number\numexpr\value{nextenumeratecount}-1\relax}%
}
\newcommand{\currentenumeratedepth}{%
	\value{enumeratedepth}%
}

\AtBeginEnvironment{enumerate}{%
	\stepcounter{enumeratedepth}
}
\AtEndEnvironment{enumerate}{%
	\addtocounter{enumeratedepth}{-1}
}
\let\olditem\item
\RenewDocumentCommand{\item}{s}{%
	\ifnum 1=\currentenumeratedepth
		\stepcounter{countitems}
		\ifnum 1=\currentenumeratecount
			\addtolength{\leftskip}{\dimexpr-\labelindent-\labelwidth-\labelsep}
			\olditem[]
		\else
			\olditem
		\fi
	\else
		\olditem
	\fi
}

\setlist[enumerate]{
	align=right,
	itemsep=0pt,
	topsep=0em,
	leftmargin=*,
}
\setlist[enumerate,1]{
	after=\computecountitems,
	before=\setupcountitems,
}
\setlist[enumerate,2]{
	label=\enumalphalphcnt*),
	leftmargin=\labelwidth,
}
\setlist[enumerate,3]{
	leftmargin=\dimexpr\labelwidth+1pt\relax,
}

\AtBeginDocument{%
	% Set ordinals to use a dot
	\renewcommand{\fmtord}[1]{.\textsuperscript{#1}\relax}%
}

\RequirePackage{pdfpages}
\newcommand{\doctitle}{}
\let\oldTOC\tableofcontents
\if@UseNotary
	\def\tableofcontents{
		\doctitle
	}
	\renewcommand{\includepdf}[2][1]{}
	\fancyhf{}
	\renewcommand{\headrulewidth}{0pt}
	\renewcommand{\footrulewidth}{0pt}
\else
	\AtBeginDocument{%
		% Underline links within text
		\let\OriginRef\ref
		\renewcommand{\ref}[1]{{\underline{\OriginRef{#1}}}}
		\let\OriginHyperref\hyperref
		\renewcommand{\hyperref}[2][]{{\underline{\OriginHyperref[#1]{#2}}}}
	}
	\renewcommand{\tableofcontents}{
		\pagenumbering{arabic}
		\oldTOC
	}
\fi

% ======================================================================
% # Número de colunas (aplicado por último, depois dos hooks dos pacotes)
% ======================================================================
\AtBeginDocument{%
	\ifdefstring{\aac@columns}{1}{\onecolumn}{}%
	\ifdefstring{\aac@columns}{2}{\twocolumn}{}%
}

\endinput