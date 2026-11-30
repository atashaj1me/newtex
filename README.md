# newtex

Scaffolds a **self-contained** LaTeX working-paper project in any directory.
Each project keeps its own copy of the class files, its own `references.bib`
and a latexmk setup, so nothing points outside the project folder.

## Install

Requires a TeX distribution with `latexmk` (MacTeX, TeX Live) and bash.

```bash
git clone https://github.com/atashaj1me/newtex.git
cd newtex
./install.sh
```

Then put your own name, affiliation and email in `~/.config/newtex/config`.

The script installs these files:

| Path | Contents |
| --- | --- |
| `~/.local/bin/newtex` | the CLI |
| `~/.local/share/newtex/` | classes, macros, logos and templates, copied from `share/` |
| `~/.config/newtex/config` | author name, affiliation and email, default class and engine |

It also adds `~/.local/bin` to `PATH` in `~/.zshrc` if that entry is missing.
Re-run `install.sh` after you edit anything under `share/`. `./uninstall.sh` removes the CLI and the kit.

## Use

```bash
newtex "My Paper"                                         # interactive, creates ./2026-My Paper/
newtex new "My Paper" --class ochna --defaults --build    # no prompts, then test-build
newtex new "CJK Essay" --engine xe --dir ~/Desktop        # xelatex project somewhere else
newtex new "My Talk" --slides --defaults --build          # beamer deck (fulbright-slides)
newtex classes                                            # list paper and slide classes
newtex update path/to/project                             # refresh style/ from the installed kit
```

## Project layout

```
<project>/
  main.tex          \documentclass{style/fulbright} ... \bibliography{references}
  references.bib    this paper's references only
  style/            brand .cls + workingpaper.cls + math-macros.tex + logo
  graphs/           figures
  .latexmkrc        engine, bibtex-on-demand, aux files in build/
  Makefile          make | make watch | make quick | make clean | make distclean
```

`make` runs `latexmk`, which runs only the passes it needs. Bibtex runs only when
your citations or `references.bib` change, and an unchanged project rebuilds instantly.
A bare `pdflatex main.tex` still works because all paths are relative to `main.tex`.

## Slides

`--slides` scaffolds a beamer deck with `fulbright-slides.cls` (16:9, Latin
Modern serif, dense by default: 9pt body, 0.8cm margins, tight display maths).
`style/` then holds the slide class, `math-macros.tex` and the two logos; there
is no `workingpaper.cls`. The class keeps the papers' theorem
environments and apacite citations, so content copies across, and adds:

| Feature | How |
| --- | --- |
| Action titles | `\begin{frame}{Full-sentence takeaway}`, up to two lines, on a crimson rule |
| Kicker | `\framesubtitle{Main result}` prints a small grey label above the title |
| Tracker | current section name, right-aligned on the kicker's row |
| Section dividers | automatic at each `\section` (number, title, agenda); `[nodividers]` turns them off |
| Backup slides | `\backupslides` starts the appendix; the footer total `n / N` counts main slides only |
| Blocks | theorems, definitions, proofs: no fill, crimson bar on the left (examples: grey bar) |
| Footer | short author · short title, `n / N`, Fulbright seal (`\footerlogo{}` removes it) |
| Title page | `\begin{frame}[plain,noframenumbering]\titlepage\end{frame}`; `\classification{...}`, `\titlelogo{...}` |

Other options go to beamer: `10pt` or `11pt` for a roomier body (titles keep their size),
`handout`, `aspectratio=43`, `c` to centre frame bodies. For a single overfull
slide, beamer's `\begin{frame}[shrink=5]` scales it down.

## Kit layout

```
bin/newtex
share/cls/          fulbright.cls, ochna.cls, workingpaper.cls (base),
                    fulbright-slides.cls (standalone beamer class)
share/preamble/     math-macros.tex
share/logos/        brand logos (classes name them via \logofile, \titlelogo, \footerlogo)
share/template/     main.tex, slides.tex, Makefile, latexmkrc, gitignore, references.bib
config.example
```

To add a brand, drop `share/cls/<brand>.cls` (built on `style/workingpaper`, as
`ochna.cls` is) and its logo into `share/logos/`, then re-run `install.sh`.

## License

MIT, see [LICENSE](LICENSE). The logos in `share/logos/` belong to their owners and are not covered.
