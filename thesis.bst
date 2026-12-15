% Unofficial thesis style. Citation order, English-language BibTeX metadata.
ENTRY { author editor title journal journaltitle shortjournal booktitle
        volume pages eid articleno year date publisher address school
        institution organization note howpublished doi url eprint
        archiveprefix primaryclass edition number } {} {}
INTEGERS { n i k total }
STRINGS { s t u v }
FUNCTION {or} { { pop$ #1 } 'skip$ if$ }
FUNCTION {and} { { skip$ } { pop$ #0 } if$ }
FUNCTION {not} { { #0 } { #1 } if$ }
FUNCTION {safe} { duplicate$ missing$ { pop$ "" } 'skip$ if$ }
FUNCTION {word} { duplicate$ empty$ 'pop$ { " " swap$ * * } if$ }
FUNCTION {comma} { duplicate$ empty$ 'pop$ { ", " swap$ * * } if$ }
FUNCTION {em} { duplicate$ empty$ 'skip$ { "\textit{" swap$ * "}" * } if$ }
FUNCTION {bold} { duplicate$ empty$ 'skip$ { "\textbf{" swap$ * "}" * } if$ }
FUNCTION {names}
{ 's := s num.names$ 'n := #1 'i := ""
  { i n > not }
  { s i "{vv~}{ll}{, jj}{, f.}" format.name$ 't :=
    t "others" =
      { " \textit{et al.}" * n 'i := }
      { i #1 >
          { i n = { " \& " } { ", " } if$ * }
          'skip$ if$
        t *
        n #5 > { " \textit{et al.}" * n 'i := } 'skip$ if$
      } if$
    i #1 + 'i :=
  } while$
}
FUNCTION {authors}
{ author empty$
    { editor empty$ { "" } { editor names " (ed.)" * } if$ }
    { author names } if$
  add.period$
}
FUNCTION {pubyear}
{ year empty$ { date empty$ { "" } { date #1 #4 substring$ } if$ } { year } if$ }
FUNCTION {yr}
{ pubyear duplicate$ empty$ 'skip$ { "(" swap$ * ")" * } if$ }
FUNCTION {pgrange}
{ pages empty$ { eid empty$ { articleno safe } { eid } if$ }
  { pages 'u := ""
    { u empty$ not }
    { u #1 #1 substring$ "-" =
        { "–" *
          { u #1 #1 substring$ "-" = }
          { u #2 global.max$ substring$ 'u := } while$ }
        { u #1 #1 substring$ * u #2 global.max$ substring$ 'u := }
      if$
    } while$
  } if$
}
FUNCTION {journalname}
{ shortjournal empty$ { journal empty$ { journaltitle safe } { journal } if$ }
  { shortjournal } if$ }
FUNCTION {access}
{ doi empty$
    { url empty$ { "" } { "\url{" url * "}" * } if$ }
    { doi 'v :=
      v #1 #16 substring$ "https://doi.org/" = { v #17 global.max$ substring$ 'v := } 'skip$ if$
      "doi:\url{" v * "}" * }
  if$
}
FUNCTION {start}
{ newline$ "\bibitem{" cite$ * "}" * write$ newline$ authors }
FUNCTION {start.title}
{ start title safe add.period$ word }
FUNCTION {finish}
{ add.period$ write$ newline$ }
FUNCTION {preprint}
{ start.title
  archiveprefix empty$ { journalname empty$ { "arXiv" } { journalname } if$ }
    { archiveprefix } if$ word
  primaryclass empty$ 'skip$ { "[" primaryclass * "]" * word } if$
  eprint safe word yr word
  doi empty$ { eprint empty$ { access word } 'skip$ if$ } { access word } if$
  finish }
FUNCTION {article}
{ journalname "l" change.case$ #1 #5 substring$ "arxiv" =
  journalname empty$ eprint empty$ not and or
    { preprint }
    { start.title journalname em word
      volume empty$ { pgrange word } { volume bold word pgrange comma } if$
      yr word
      volume empty$ { access word } 'skip$ if$ finish }
  if$
}
FUNCTION {publisher.info}
{ publisher empty$
    { school empty$ { institution empty$ { organization safe } { institution } if$ } { school } if$ }
    { publisher } if$
  duplicate$ empty$ { pop$ pubyear } { address safe comma pubyear comma } if$
  duplicate$ empty$ 'skip$ { "(" swap$ * ")" * } if$ }
FUNCTION {inproceedings}
{ start.title booktitle empty$ 'skip$ { "in" word booktitle em word } if$
  author empty$ editor empty$ or 'skip$ { "(eds " editor names * ")" * word } if$
  volume safe bold word pgrange word publisher.info word
  doi empty$ 'skip$ { add.period$ access word } if$ finish }
FUNCTION {book}
{ start title safe em word add.period$ edition safe word publisher.info word finish }
FUNCTION {misc}
{ eprint empty$
   { start.title howpublished safe word publisher.info word access word note safe word finish }
   { preprint } if$ }
FUNCTION {incollection} { inproceedings }
FUNCTION {conference} { inproceedings }
FUNCTION {inbook} { inproceedings }
FUNCTION {proceedings} { book }
FUNCTION {booklet} { book }
FUNCTION {phdthesis} { book }
FUNCTION {mastersthesis} { book }
FUNCTION {techreport} { start.title number safe word publisher.info word access word finish }
FUNCTION {online} { misc }
FUNCTION {electronic} { misc }
FUNCTION {unpublished} { misc }
FUNCTION {manual} { misc }
FUNCTION {dataset} { misc }
FUNCTION {software} { misc }
FUNCTION {default.type} { misc }
FUNCTION {count} { total #1 + 'total := }
FUNCTION {begin.bib}
{ preamble$ empty$ 'skip$ { preamble$ write$ newline$ } if$
  total #0 =
    { "\thesischapter{References}" write$ newline$ }
    { "\begin{thebibliography}{" total int.to.str$ * "}" * write$ newline$
      "\thesisrefsetup\thesisroman" write$ newline$ }
  if$ }
FUNCTION {end.bib}
{ total #0 > { "\end{thebibliography}" write$ newline$ } 'skip$ if$ }
READ
ITERATE {count}
EXECUTE {begin.bib}
ITERATE {call.type$}
EXECUTE {end.bib}
