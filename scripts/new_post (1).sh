#!/usr/bin/env bash
# =============================================================================
#  new_post.sh — Δημιουργεί ένα νέο αρχείο ανάρτησης με πρότυπο front matter.
#
#  Χρήση:
#     ./scripts/new_post.sh 05 "Ο τίτλος σου"
#     ./scripts/new_post.sh 05 "Ο τίτλος σου" video     # αν η ανάρτηση έχει ΒΙΝΤΕΟ
#     ./scripts/new_post.sh 05 "Ο τίτλος σου" image      # default (εικόνα)
#     ./scripts/new_post.sh 05 "Ο τίτλος σου" github     # post ΜΟΝΟ στο GitHub
#
#  Τι κάνει:
#    1. Παίρνει τη σημερινή ημερομηνία.
#    2. Φτιάχνει slug από τον τίτλο (Ελληνικά→ASCII, UTF-8 safe).
#    3. Δημιουργεί _posts/YYYY-MM-DD-NN-slug.md με πρότυπο.
#    4. Υπενθυμίζει τα επόμενα βήματα.
# =============================================================================
set -euo pipefail

# --- έλεγχος ορισμάτων ---
if [[ $# -lt 2 ]]; then
  echo "Χρήση: $0 <αριθμός_π.χ._05> \"<τίτλος>\" [image|video|github]" >&2
  exit 1
fi

NUM="$1"
TITLE="$2"
MEDIA="${3:-image}"   # image (default), video, github

if ! [[ "$NUM" =~ ^[0-9]{2,}$ ]]; then
  echo "Σφάλμα: ο αριθμός πρέπει να είναι ψηφία (π.χ. 05, 12). Έλαβε: $NUM" >&2
  exit 1
fi

# --- εύρεση ρίζας repo ---
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
ROOT_DIR="$( cd "$SCRIPT_DIR/.." && pwd )"
POSTS_DIR="$ROOT_DIR/_posts"
IMG_DIR="$ROOT_DIR/assets/img/posts"
mkdir -p "$POSTS_DIR" "$IMG_DIR"

DATE="$(date +%Y-%m-%d)"

# --- slugify με Python (UTF-8 safe) ---
slugify() {
  python3 -c '
import sys, re, unicodedata
text = unicodedata.normalize("NFC", sys.argv[1])
table = {
    "Α":"a","Ά":"a","α":"a","ά":"a","Β":"v","β":"v","Γ":"g","γ":"g","Δ":"d","δ":"d",
    "Ε":"e","Έ":"e","ε":"e","έ":"e","Ζ":"z","ζ":"z","Η":"i","Ή":"i","η":"i","ή":"i",
    "Θ":"th","θ":"th","Ι":"i","Ί":"i","Ϊ":"i","ι":"i","ί":"i","ϊ":"i","ΐ":"i",
    "Κ":"k","κ":"k","Λ":"l","λ":"l","Μ":"m","μ":"m","Ν":"n","ν":"n","Ξ":"x","ξ":"x",
    "Ο":"o","Ό":"o","ο":"o","ό":"o","Π":"p","π":"p","Ρ":"r","ρ":"r","Σ":"s","σ":"s","ς":"s",
    "Τ":"t","τ":"t","Υ":"y","Ύ":"y","Ϋ":"y","υ":"y","ύ":"y","ϋ":"y","ΰ":"y",
    "Φ":"f","φ":"f","Χ":"ch","χ":"ch","Ψ":"ps","ψ":"ps","Ω":"o","Ώ":"o","ω":"o","ώ":"o",
    " ":"-","_":"-",
}
out = "".join(table.get(ch, ch) for ch in text).lower()
out = re.sub(r"[^a-z0-9-]", "-", out)
out = re.sub(r"-+", "-", out).strip("-")
print(out)
' "$1"
}

SLUG="$(slugify "$TITLE")"
FILE="$POSTS_DIR/$DATE-$NUM-$SLUG.md"

if [[ -f "$FILE" ]]; then
  echo "Σφάλμα: υπάρχει ήδη $FILE" >&2; exit 1
fi

# --- διακόσμηση front matter ανάλογα με το μέσο ---
case "$MEDIA" in
  video)
    MEDIA_BLOCK="video:         /assets/img/posts/$NUM.mp4
video_poster:  /assets/img/posts/${NUM}-poster.png
video_alt:     Βίντεο ανάρτησης"
    PUBLISHED_ON='["X", "Telegram", "Discord"]'
    GITHUB_ONLY="false"
    ;;
  github)
    MEDIA_BLOCK="image:         /assets/img/posts/$NUM.png
image_alt:     Εικόνα ανάρτησης"
    PUBLISHED_ON='[]'
    GITHUB_ONLY="true"
    ;;
  image|*)
    MEDIA_BLOCK="image:         /assets/img/posts/$NUM.png
image_alt:     Εικόνα ανάρτησης"
    PUBLISHED_ON='["X", "Telegram", "Discord"]'
    GITHUB_ONLY="false"
    ;;
esac

# --- δημιουργία αρχείου ---
cat > "$FILE" <<EOF
---
seq:           "$NUM"
title:         "$TITLE"
date:          $DATE
author:        Centaurus
reading_time:  3
$MEDIA_BLOCK
image_caption: ""
published_on:  $PUBLISHED_ON
github_only:   $GITHUB_ONLY
tag_url:       ""
tags:          []
description:   Σύντομη περίληψη (για SEO/meta).
---

# $TITLE

Εδώ γράφεις την **πλήρη ανάλυση** — 2-3 σελίδες κειμένου με εξηγήσεις, πηγές,
συμφραζόμενα. Στα μέσα (X/Telegram/Discord) έχεις ήδη ανεβάσει την εικόνα ή το
βίντεο + 2 προτάσεις + το link αυτής της σελίδας.

## Εισαγωγή

Γράψε εδώ 1-2 παραγράφους που βάζουν το θέμα.

## Ανάλυση

Γράψε εδώ την κύρια ανάλυση — παραγράφους, λίστες, πίνακες, quotes.

## Συμπεράσματα

Γράψε εδώ το κλείσιμο.

## Σύνδεσμοι

- [Αρχείο]({{ '/archive/' | relative_url }})
- [Μόνο στο GitHub]({{ '/github-only/' | relative_url }})
EOF

echo ""
echo "✓ Δημιουργήθηκε: $FILE"
echo ""
echo "Επόμενα βήματα:"
echo "  1. Βάλε το αρχείο media (εικόνα/βίντεο) στο: assets/img/posts/$NUM"
if [[ "$MEDIA" == "video" ]]; then
  echo "     - βίντεο:     assets/img/posts/$NUM.mp4"
  echo "     - poster:     assets/img/posts/${NUM}-poster.png  (στατική εικόνα πριν το play)"
elif [[ "$MEDIA" == "github" ]]; then
  echo "     - εικόνα:     assets/img/posts/$NUM.png"
  echo "     Αυτό το post ΔΕΝ θα ανεβεί στα μέσα (github_only: true)."
else
  echo "     - εικόνα:     assets/img/posts/$NUM.png"
fi
echo "  2. Άνοιξε το αρχείο και συμπλήρωσε:"
echo "     - tag_url:        το URL της ανάρτησης στα μέσα (πίσω-συμπλήρωση μετά το post)"
echo "     - description:    σύντομη περίληψη"
echo "     - tags:           λίστα tags"
echo "     - το κείμενο κάτω από το front matter"
echo "  3. git add _posts/ assets/img/posts/ && git commit -m \"post $NUM: $TITLE\" && git push"
if [[ "$MEDIA" != "github" ]]; then
  echo "  4. Ανεβάσε στα μέσα: εικόνα/βίντεο + 2 προτάσεις + το URL του post + #centaurus-signals"
fi
echo ""
echo "URL του post (μετά το build):"
echo "  https://centaurus-dgcarnator.github.io/centaurus-signals/posts/${DATE//-/}$NUM-$SLUG.html"
