% -----------------------------------------------------------------------------
% Contributors:
% -----------------------------------------------------------------------------
% Vasile Drumea - 2022-2023 - Created the first known latex template for UTM reports
% Alex Andries - 2025 - Added code to format the Bibliography according to UTM standards and Appendix styling
% Artiom Balan, Denis Prodan - 2025 - Rewrote it from scratch, simplifying it
% 2026 - Brought class into compliance with the official PAPER FORMATTING GUIDELINES
%        (title page, list of abbreviations, page numbering, spacing/typography fixes)
% -----------------------------------------------------------------------------


\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{utm_report}[2026/09/22 Official UTM PBL/Thesis Report Class]

% 12pt text size
\LoadClass[12pt]{report}

% Margins 2cm except for 1cm on the right
\RequirePackage[a4paper,top=2cm,right=1cm,bottom=2cm,left=2cm]{geometry}
\RequirePackage[english]{babel}


\PassOptionsToPackage{hyphens}{url}   % Allow breaking long url-s at hyphens
\RequirePackage{amsmath,graphicx,float,hyperref}
% Links stay clickable but get no coloured rectangles around them
\hypersetup{hidelinks}


% ===================
% Fonts: Times New Roman (body) and Courier New (code)
% ===================
% Compile with XeLaTeX or LuaLaTeX (recommended; on Overleaf: Menu -> Compiler)
% to get the REAL Times New Roman and Courier New fonts when they are installed
% (Windows, macOS). Fallbacks:
%   - XeLaTeX/LuaLaTeX without the MS fonts -> TeX Gyre Termes / Cursor
%   - pdfLaTeX -> newtx (Times clone with TNR metrics), or mathptmx if newtx
%     is missing; Courier (pcr) for monospaced text.
% \ttfamily (inline \verb, \url, \texttt and minted listings) is set to the
% Courier New lookalike in every case.
\RequirePackage{iftex}
\ifPDFTeX
  \RequirePackage[T1]{fontenc}
  \IfFileExists{newtxtext.sty}{%
    \RequirePackage{newtxtext}%
    \RequirePackage{newtxmath}%
  }{%
    \RequirePackage{mathptmx}%
  }
  \renewcommand{\ttdefault}{pcr}   % Courier (Courier New lookalike)
\else
  \RequirePackage{mathptmx}        % Times-style math symbols
  \RequirePackage[no-math]{fontspec}
  \IfFontExistsTF{Times New Roman}
    {\setmainfont{Times New Roman}}
    {\setmainfont{TeX Gyre Termes}}
  \IfFontExistsTF{Courier New}
    {\setmonofont{Courier New}}
    {\setmonofont{TeX Gyre Cursor}}
\fi
\RequirePackage{titlesec} % provides \titleformat, \titlespacing
\RequirePackage{indentfirst}  % Indent first paragraph
\RequirePackage{etoolbox}  % provides \AtBeginEnvironment
\RequirePackage{fvextra}  % Gotta load this before csquotes
\RequirePackage{csquotes}
\RequirePackage{needspace}  % keep headings from landing at the bottom of a page
\RequirePackage{tikz}       % diagrams drawn directly in LaTeX
\usetikzlibrary{arrows.meta,positioning}


% ===================
% Text and chapter titles
% ===================

% 1.5 line spacing
\RequirePackage{setspace}
\setstretch{1.5}

% 1.25 cm paragraph indentation
\setlength{\parindent}{1.25cm}

% No extra space before or after paragraphs
\setlength{\parskip}{0pt}

% Remove any extra space between list items
\RequirePackage{enumitem}
\setlist{itemsep=0pt, topsep=0pt, parsep=0pt, partopsep=0pt}

% Sets the separator between lists and left margin aligned with paragraphs
\setlist{nolistsep}
% The list label (dash, a), 1)) starts at the paragraph indent (1.25 cm);
% wrapped lines align with the text of the item
\setlist[itemize]{label={--}, labelindent=\parindent, leftmargin=*}
\setlist[enumerate]{labelindent=\parindent, leftmargin=*}

% Numbered lists: a) b) c) ... for the first level, 1) 2) 3) ... for the second
\setlist[enumerate,1]{label=\alph*)}
\setlist[enumerate,2]{label=\arabic*)}


% Chapter titles: centered, 13pt, bold, UPPERCASE (auto-uppercased regardless
% of how the title is typed in the source, per the formatting guidelines)
% A single space separates the number from the title ("1 DOMAIN ANALYSIS").
\titleformat{\chapter}[block]
  {\centering\bfseries\fontsize{13pt}{16pt}\selectfont}
  {\thechapter}
  {0.25em}
  {\MakeUppercase}
% The title starts at the top margin, i.e. 2 cm from the top edge of the page,
% followed by one empty line (the guide allows at most one line interval)
\titlespacing*{\chapter}{0pt}{\utmchaptertopskip}{1\baselineskip}

% Fine-tuning so that the top of the chapter title is exactly at 2 cm
\newcommand{\utmchaptertopskip}{-27.3pt}

% Section (subchapter) titles: left-aligned, 12pt, bold, indented by 1.25cm
\titleformat{\section}[hang]
  {\bfseries\fontsize{12pt}{14pt}\selectfont}
  {\thesection}
  {0.25em}
  {}
\titlespacing*{\section}{1.25cm}{\baselineskip}{0pt}

% Only two numbering levels are used (1 and 1.1): no 1.1.1 subsections
\setcounter{secnumdepth}{1}
\titleformat{\subsection}[hang]
  {\bfseries\fontsize{12pt}{14pt}\selectfont}
  {}
  {0pt}
  {}
\titlespacing*{\subsection}{1.25cm}{\baselineskip}{0pt}

% Chapter/subchapter titles should not appear at the bottom of a page:
% require some room below a section/subsection heading before allowing a break
\pretocmd{\section}{\Needspace*{4\baselineskip}}{}{}
\pretocmd{\subsection}{\Needspace*{3\baselineskip}}{}{}


% Abstract keywords: label in bold, keywords in italic
\newcommand{\keywords}[1]{\textbf{Keywords:} \textit{#1}\par}

\preto\figure{\vspace{5pt}}  % add a bit of space before every figure



% ===================
% Table Of Contents (TOC, LOF, LOT, Glossary)
% ===================


% Deepest level : X.X
\setcounter{tocdepth}{1}

% Set TOC entries (chapters and sections) to 12pt font

% Rename titles in English
\addto\captionsenglish{%
  \renewcommand{\contentsname}{TABLE OF CONTENTS}%
  \renewcommand{\listfigurename}{LIST OF FIGURES}%
  \renewcommand{\listtablename}{LIST OF TABLES}%
  \renewcommand{\glossaryname}{GLOSSARY}%
}


\RequirePackage{tocloft}        % Customize TOC/LOF/LOT

% Set fonts for TOC entries
\renewcommand{\cftchapfont}{\bfseries}
% Chapter titles are bold in the TOC, but their numbers and page numbers are not
\renewcommand{\cftchappresnum}{\mdseries}
\renewcommand{\cftchappagefont}{\mdseries}
\renewcommand{\cftsecfont}{}

% Titles font, centered, 14pt
\renewcommand{\cfttoctitlefont}{\hfill \fontsize{14}{17}\selectfont \bfseries}
\renewcommand{\cftloftitlefont}{\hfill \fontsize{14}{17}\selectfont \bfseries}
\renewcommand{\cftlottitlefont}{\hfill \fontsize{14}{17}\selectfont \bfseries}
\renewcommand{\cftaftertoctitle}{\hfill\hfill}
\renewcommand{\cftafterloftitle}{\hfill}
\renewcommand{\cftafterlottitle}{\hfill}

% Remove extra vertical space between chapters and sections in TOC
\setlength{\cftbeforechapskip}{0pt}   % space before chapter entry
\setlength{\cftbeforesecskip}{0pt}   % space before section entry
\setlength{\cftparskip}{0pt}

% Titles skips
\setlength{\cftbeforetoctitleskip}{-24.4pt} % title top at 2 cm, like chapter titles
\setlength{\cftaftertoctitleskip}{10pt}
\setlength{\cftbeforeloftitleskip}{0pt}
\setlength{\cftafterloftitleskip}{10pt}
\setlength{\cftbeforelottitleskip}{0pt}
\setlength{\cftafterlottitleskip}{10pt}

% Indentation of entries in TOC
\setlength{\cftchapindent}{0pt}
\setlength{\cftsecindent}{1.5em}    % indent sections by 1.5em

% Control dot leaders
\renewcommand{\cftpartleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}



\setlength{\cftbeforefigskip}{0pt}       % space before figures in LOF
\setlength{\cftbeforetabskip}{0pt}       % space before tables in LOT
\setlength{\cftfigindent}{0pt}
\setlength{\cfttabindent}{0pt}


% ===================
% Code Listings
% ===================

\RequirePackage{minted}

% Global settings for all minted code blocks,
% Set font to Courier New and size to small globally
\setminted{
    style=bw,               % black & white: the guide requires black font colour
    frame=lines,           % Add frame around code blocks
    linenos=true,           % Add line numbers
    numbersep=10pt,         % Distance between line numbers and code
    framesep=8pt,           % Space between code and the frame
    framerule=0.2mm,         % Frame thickness
    breaklines=true,
    baselinestretch=1,      % line spacing should be 1 instead of 1.5 like the rest of the text
    fontfamily=tt,          % \ttfamily = Courier New (see the Fonts section)
}
\setminted{fontsize=\fontsize{10pt}{12pt}\selectfont}


% Add chapter numbering to the caption and TOC of listings
\makeatletter
\renewcommand*{\thelisting}{\thechapter.\arabic{listing}}
\@addtoreset{listing}{chapter}
\makeatother




% ===================
% Tables
% ===================

\RequirePackage{array}        % For column definition
\RequirePackage{tabularx}     % For automatic column width
\RequirePackage{makecell}     % For line breaks inside cells
\RequirePackage{booktabs}     % For professional-looking horizontal lines
\RequirePackage{ragged2e}
\RequirePackage{longtable}    % Tables that continue over several pages

% 11pt font, single line spacing (overriding the document's 1.5 spacing) inside tables
\AtBeginEnvironment{tabular}{\setstretch{1}\fontsize{11pt}{13pt}\selectfont}
\AtBeginEnvironment{tabularx}{\setstretch{1}\fontsize{11pt}{13pt}\selectfont}
\AtBeginEnvironment{longtable}{\setstretch{1}\fontsize{11pt}{13pt}\selectfont}

% \setstretch{1} is used instead of \singlespacing, because \singlespacing adds
% a \vskip of one line, which appeared as a gap between the table name and the table

% set border width
\setlength{\arrayrulewidth}{0.5pt}
% Increase row height in tables
\renewcommand*{\arraystretch}{1}   % single line spacing inside tables

% Justified paragraph column type for body cells
\newcolumntype{Y}{>{\noindent\justifying\arraybackslash}X}

% Multi-page tables (guide: "Continuation of table 1.1", right-aligned, here
% followed by the table name, and the column headers repeated at the top of
% every page). Usage:
%
%   \begin{longtable}{|p{4cm}|p{\LTrest{2}{4cm}}|}   % full text width
%     \longtablecaption{Table title}\label{tbl:x}\\
%     \hline \textbf{A} & \textbf{B} \\ \hline
%   \endfirsthead
%     \tablecontinuation{2}
%     \hline \textbf{A} & \textbf{B} \\ \hline
%   \endhead
%     \hline
%   \endfoot
%     ... rows ...
%   \end{longtable}
%
% \longtablecaption = \caption that also remembers the title for the
% continuation line; #1 of \tablecontinuation = number of columns.
\newcommand{\longtablecaption}[1]{\noalign{\gdef\utmlongtabletitle{#1}}\caption{#1}}
\newcommand{\utmlongtabletitle}{}
\newcommand{\tablecontinuation}[1]{%
  \multicolumn{#1}{@{}r@{}}{\textbf{Continuation of table \thetable{} -- \utmlongtabletitle}}\\%
}
\setlength{\LTcapwidth}{\textwidth}  % right-align the caption to the text edge
\setlength{\LTpre}{0pt}
% Long tables start at the left margin and end at the right one (full text width)
\setlength{\LTleft}{0pt}
\setlength{\LTright}{0pt plus 1fill}
% Width left for the last column of a long table, so that the table is exactly
% as wide as the text: \LTrest{<number of columns>}{<sum of the other column widths>}
\newcommand{\LTrest}[2]{\dimexpr\textwidth-(#2)-#1\tabcolsep*2-\numexpr#1+1\relax\arrayrulewidth\relax}
\setlength{\LTpost}{\baselineskip}



% ===================
% Captions
% ===================

\RequirePackage{caption}

\DeclareCaptionLabelSeparator{dash}{ -- }

\captionsetup[figure]{
    labelfont=bf,
	labelsep=dash,
	font={bf},
	format=plain,
    aboveskip=10pt
}

\captionsetup[subfigure]{
    labelformat=simple,
    labelsep=none
}

\captionsetup[listing]{
    labelfont=bf,
    labelformat=simple,
    labelsep=dash,
    font={bf},
    % aboveskip doesn't work in here for some reason, so we set it globally to 0pt,
    % and adjust the spacing in other captions (where aboveskip it works)
}

\DeclareCaptionLabelFormat{tablel}{Table #2}
\captionsetup[table]{
    labelfont=bf,
    labelformat=tablel,
    font={bf},
    position=top,
	labelsep=dash, 
	justification=raggedleft, 
	singlelinecheck=off,
    skip=0pt              % no space between the table name and the table
}

\setlength{\abovecaptionskip}{0pt} 
\setlength{\belowcaptionskip}{0pt}



% ================================
% Bibliography: IEEE style (required by the PBL Methodological Guide)
%
% - entries are numbered in order of first citation, cited as [1] or [8, p. 231]
%   (\cite[p.~231]{key});
% - export the .bib from Zotero (File -> Export Library -> BibLaTeX/BibTeX);
% - online sources: give `urldate = {YYYY-MM-DD}` to print
%   "[Online]. Accessed on: Month DD, YYYY. Available: URL"
%   exactly like the reference list of the guide.
% Requires the biblatex-ieee package (included in Overleaf and full TeX Live;
% on a minimal TeX Live install: tlmgr install biblatex-ieee).
% ================================
\RequirePackage[style=ieee,giveninits=false,sorting=none,backend=biber,urldate=long,dashed=false]{biblatex}

% Authors are written with the full given name first: "Nurul Sarkar"

% The guide's reference list numbers entries as "1." (not "[1]")
\DeclareFieldFormat{labelnumberwidth}{#1.}
\setlength{\biblabelsep}{0.5em}

% Let long URLs break anywhere instead of running into the margin
\setcounter{biburlnumpenalty}{9000}
\setcounter{biburllcpenalty}{9000}
\setcounter{biburlucpenalty}{9000}

% "[Online]. Accessed on: July 10, 2025. Available: URL" (guide, pp. 112-114).
% biblatex-ieee prints "Accessed: Jul. 10, 2025. [Online]. Available: URL",
% so the order, wording and month names are adjusted here.
\DefineBibliographyStrings{english}{
  january   = {January},  february = {February}, march    = {March},
  april     = {April},    may      = {May},      june     = {June},
  july      = {July},     august   = {August},   september = {September},
  october   = {October},  november = {November}, december = {December},
  urlseen   = {Accessed on\addcolon},
  url       = {Available},
}
\renewbibmacro*{url+urldate}{%
  \iffieldundef{url}{}{%
    \printtext{[Online]}%
    \setunit{\adddot\addspace}%
    \printurldate
    \setunit{\adddot\addspace}%
    \printfield{url}%
  }%
}


% ===================
% Page numbering
% ===================
% Rules: page numbers at the bottom centre; preliminary pages (abstract, TOC)
% are counted towards the total page count but must not display a number;
% visible pagination begins on the Introduction page (showing its true page
% number, not restarting at 1).

% Call right after \begin{document}: hides the numbers of the preliminary pages
% (the count still starts at 1 on the first page).
\newcommand{\utmfrontmatter}{%
  \pagenumbering{gobble}%
}


% Call right before \include{chapters/ch0_introduction}: resumes displaying
% page numbers, continuing the count instead of restarting it.
\newcommand{\utmmainmatter}{%
  \renewcommand{\thepage}{\arabic{page}}%
}


% ===================
% Appendix
% ===================

% Appendices (use after \appendix):
%   \appendixchapter{Title}
% The first call opens the "APPENDICES" chapter (title at 2 cm, listed in the
% TOC); every appendix starts on a new page with "Appendix A" and its title
% centred beneath, as in the guide. Figures, tables and formulas inside are
% numbered A.1, B.1, ...
\newcommand{\appendixchapter}[1]{%
  \ifnum\value{chapter}=0
    \chapter*{APPENDICES}%
    \addcontentsline{toc}{chapter}{APPENDICES}%
  \else
    \clearpage
  \fi
  \refstepcounter{chapter}%
  \addcontentsline{toc}{section}{Appendix \Alph{chapter}. #1}%
  {\centering\bfseries
   {\fontsize{13pt}{16pt}\selectfont Appendix \Alph{chapter}\par}
   #1\par}%
  \vspace{\baselineskip}%
}