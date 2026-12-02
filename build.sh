#!/bin/bash
# Build the encrypted reading rooms (one self-contained page per course).
#   - American Lit  -> root            https://jbells17.github.io/class-texts/
#   - Philosophy    -> /philosophy/    https://jbells17.github.io/class-texts/philosophy/
# Each page: all that course's PDFs embedded + encrypted with the class password.
set -e
cd "$(dirname "$0")"

if [ ! -f .password ]; then echo "ERROR: no .password file."; exit 1; fi
PW="$(cat .password)"

build_course () {  # <title> <texts_dir> <output_dir>
  local title="$1" texts="$2" outdir="$3"
  echo "==> $title"
  rm -f _build/src.html
  python3 make_pages.py "$title" "$texts" "_build/src.html"
  mkdir -p "$outdir"
  rm -f "$outdir/index.html"
  npx --yes staticrypt@3 _build/src.html -p "$PW" --remember 1 --short -d "$outdir"
  mv "$outdir/src.html" "$outdir/index.html"
}

build_course "American Lit Reading Room"      "texts/amlit"      "."
build_course "Philosophy in Lit Reading Room" "texts/philosophy" "philosophy"
# Unlinked from the main rooms: for the pre-assessment revision only, so
# make-up students using the main room never see the model essay.
build_course "AmLit Revision Room"            "texts/amlit-revision" "amlit-revision"
build_course "Unit 1 Summative Writing Assessment Revision Room" "texts/amlit-unit1-revision" "amlit-unit1-revision"
# Unlinked: texts for the Unit 4 ethics pilot seminar (spring 2027).
build_course "Film Analysis- Ethics"            "texts/film-analysis-ethics" "film-analysis-ethics"
# Unlinked: texts and Passage Bank for the Unit 3 Catcher in the Rye Socratic seminar.
build_course "Catcher in the Rye Seminar Reading Room" "texts/catcher-seminar" "catcher-seminar"
# Unlinked: texts for the Unit 3 Summative Writing Assessment (reading packet, novel, five unit texts; no Passage Bank).
build_course "Unit 3 Writing Assessment Reading Room" "texts/unit3-writing" "unit3-writing"
# Unlinked: texts for the Unit 2 fall Writing Final (reading packet, The Great Gatsby, Transitions Handout).
build_course "Unit 2 Writing Final Reading Room" "texts/unit2-writing" "unit2-writing"
# Unlinked: texts for the Philosophy Unit 3.2 Summative Writing Assessment (The Stranger, four Existentialism texts, four writing handouts).
build_course "Unit 3.2 Writing Assessment Reading Room" "texts/philosophy-unit3-2-writing" "philosophy-unit3-2-writing"
# Unlinked: texts for the Philosophy Unit 3.2 Socratic seminar (The Stranger, four Existentialism texts, additional evidence quotes).
build_course "Seminar 3.2" "texts/seminar3-2" "seminar3-2"

echo "==> Done."
echo "   American Lit: https://jbells17.github.io/class-texts/"
echo "   Philosophy:   https://jbells17.github.io/class-texts/philosophy/"
echo "   AmLit Revision: https://jbells17.github.io/class-texts/amlit-revision/"
echo "   Unit 1 Revision: https://jbells17.github.io/class-texts/amlit-unit1-revision/"
echo "   Film Analysis- Ethics: https://jbells17.github.io/class-texts/film-analysis-ethics/"
echo "   Catcher Seminar: https://jbells17.github.io/class-texts/catcher-seminar/"
echo "   Unit 3 Writing: https://jbells17.github.io/class-texts/unit3-writing/"
echo "   Unit 2 Writing Final: https://jbells17.github.io/class-texts/unit2-writing/"
echo "   Philosophy Unit 3.2 Writing: https://jbells17.github.io/class-texts/philosophy-unit3-2-writing/"
echo "   Philosophy Seminar 3.2: https://jbells17.github.io/class-texts/seminar3-2/"
