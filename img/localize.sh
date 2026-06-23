#!/usr/bin/env bash
# ============================================================================
# localize.sh — Pasino La Grande Motte
# Télécharge toutes les images du site en local dans img/ ET réécrit les pages
# HTML pour pointer vers ces fichiers (plus aucune dépendance au CDN Partouche).
#
# À lancer UNE fois, depuis n'importe où :   bash img/localize.sh
# (nécessite curl + perl — présents par défaut sur macOS/Linux)
# ============================================================================
set -euo pipefail

# Se placer à la racine du site (dossier parent de ce script)
cd "$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p img/icons

B="https://casino-grandemotte.partouche.com"
HERO="https://cdn.partouche.com/98feedd0-7710-11ee-a6b4-2319ca9439c4.webp?twic=v1/cover=1400x720/output=auto"

dl () { # url  dest
  if curl -fsSL "$1" -o "$2"; then echo "  ✓ $2"; else echo "  ✗ ÉCHEC : $1"; fi
}

echo "→ Téléchargement des images dans img/ ..."
dl "$HERO"                               img/hero-ambiance.webp
dl "$B/assets/bg-CWOQi8_l.webp"          img/bg1.webp
dl "$B/assets/background-UkCMrZuv.webp"  img/bg2.webp
dl "$B/assets/jackpot-B-TQ_44f.webp"     img/jackpot.webp
dl "$B/assets/card-DNe8eV7V.webp"        img/card.webp
dl "$B/assets/logopplus-BZW41AAw.webp"   img/pplus.webp
dl "$B/assets/gouv-DCDbdQ42.png"         img/gouv.png
dl "$B/img/anj_18.webp"                  img/anj18.webp
for ic in geo phone time parking tickets; do
  dl "$B/icons/fond_blanc/$ic.svg"       "img/icons/$ic.svg"
done

echo "→ Réécriture des liens dans les pages HTML ..."
repl () { # motif  remplacement
  perl -0777 -pi -e "s#\Q$1\E#$2#g" ./*.html
}
repl "$HERO"                                  "img/hero-ambiance.webp"
repl "$B/assets/bg-CWOQi8_l.webp"             "img/bg1.webp"
repl "$B/assets/background-UkCMrZuv.webp"      "img/bg2.webp"
repl "$B/assets/jackpot-B-TQ_44f.webp"        "img/jackpot.webp"
repl "$B/assets/card-DNe8eV7V.webp"           "img/card.webp"
repl "$B/assets/logopplus-BZW41AAw.webp"      "img/pplus.webp"
repl "$B/assets/gouv-DCDbdQ42.png"            "img/gouv.png"
repl "$B/img/anj_18.webp"                     "img/anj18.webp"
for ic in geo phone time parking tickets; do
  repl "$B/icons/fond_blanc/$ic.svg"          "img/icons/$ic.svg"
done

echo "✅ Terminé. Le site est maintenant 100 % auto-hébergé (dossier img/)."
echo "   Vérifie avec : grep -l 'partouche.com' *.html  (ne doit plus rien renvoyer)"
