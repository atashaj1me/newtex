\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ochna}[2026/04/22 v0.2 Ochna Research working-paper class]

% =====================================================================
%  OCHNA RESEARCH WORKING-PAPER CLASS
%  File: <project>/style/ochna.cls
% ---------------------------------------------------------------------
%  Personal research brand (Nguyen Chi Thang / Ochna Research).
%  Wraps the shared workingpaper base class with Ochna-specific
%  masthead copy, logo, and colour tokens.
%
%  Usage (in <project>/main.tex, with this file vendored under style/):
%
%     \documentclass{style/ochna}
%     \title{...}  \author{...}  \date{\today}
%     \classification{Classification: Technical Note}  % optional override
%     \subject{Asset Pricing}                          % optional override
%     \begin{document}\maketitle ... \bibliography{references}\end{document}
%
%  Path-in-\documentclass is used so that pdflatex resolves the class
%  via relative path (no TEXINPUTS env required). \LoadClass below
%  mirrors the pattern for the shared base.
% =====================================================================


% ---------------------------------------------------------------------
%  Options -- forwarded to the shared base. Recognised here for
%  documentation only.
%    anonymous          double-blind mode
%    a4paper,11pt,...   passed through to base -> article
% ---------------------------------------------------------------------
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{style/workingpaper}}
\ExecuteOptions{a4paper,11pt}
\ProcessOptions\relax

\LoadClass{style/workingpaper}


% ---------------------------------------------------------------------
%  Ochna brand defaults
%
%  All three masthead slots can be overridden per-paper by calling the
%  same commands again inside main.tex before \maketitle.
% ---------------------------------------------------------------------
\classification{Classification: Technical Note}
\subject{}                                 % e.g. \subject{Macro-Finance}
\logofile{black_full.png}                  % resolved via \graphicspath
\logoscale{1}
\mastheadbottomskip{-5pt}


% ---------------------------------------------------------------------
%  Brand colour tokens -- available in the document for authors to
%  apply to emphasised text, rule colours, custom title styling, etc.
%  Adjust the HEX values if an official Ochna palette exists.
% ---------------------------------------------------------------------
\definecolor{ochnablack}{HTML}{000000}
\definecolor{ochnaaccent}{HTML}{1F3A68}    % conservative deep blue; overridable


\endinput
