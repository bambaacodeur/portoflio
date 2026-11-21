#!/usr/bin/env bash
# Crée un nouvel article de blog et l'ajoute à web/blog/posts.json (en brouillon).
#
# Usage :
#   tool/new-article.sh <slug> "<Titre>" "<Résumé>" "Tag1,Tag2" [temps de lecture]
# Exemple :
#   tool/new-article.sh spring-security-jwt "Sécuriser une API avec JWT" \
#     "Mise en place de Spring Security 6 et JWT pas à pas." "Spring Boot,Sécurité" "8 min"
#
# Ensuite : écrire le contenu dans web/blog/articles/<slug>/index.html,
# passer "draft" à false dans posts.json, puis lancer tool/deploy.sh.
set -euo pipefail
cd "$(dirname "$0")/.."

slug=${1:?slug manquant (ex: spring-security-jwt)}
title=${2:?titre manquant}
summary=${3:?résumé manquant}
tags=${4:-}
reading=${5:-"5 min"}

[[ "$slug" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || { echo "Slug invalide : minuscules, chiffres et tirets uniquement." >&2; exit 1; }
dir="web/blog/articles/$slug"
[[ -e "$dir" ]] && { echo "L'article $dir existe déjà." >&2; exit 1; }

date=$(date +%F)

python3 - "$slug" "$title" "$summary" "$tags" "$reading" "$date" <<'PY'
import html, json, sys
slug, title, summary, tags, reading, date = sys.argv[1:]
months = ["janvier","février","mars","avril","mai","juin","juillet","août","septembre","octobre","novembre","décembre"]
y, m, d = date.split("-")
date_fr = f"{int(d)} {months[int(m)-1]} {y}"

tpl = open("web/blog/_template/index.html", encoding="utf-8").read()
for k, v in {"__TITLE__": html.escape(title), "__SUMMARY__": html.escape(summary), "__SLUG__": slug,
             "__DATE_FR__": date_fr, "__DATE__": date, "__READING__": html.escape(reading)}.items():
    tpl = tpl.replace(k, v)
import os
os.makedirs(f"web/blog/articles/{slug}")
open(f"web/blog/articles/{slug}/index.html", "w", encoding="utf-8").write(tpl)

path = "web/blog/posts.json"
posts = json.load(open(path, encoding="utf-8"))
posts.insert(0, {"slug": slug, "title": title, "summary": summary, "date": date, "readingTime": reading,
                 "tags": [t.strip() for t in tags.split(",") if t.strip()], "draft": True})
open(path, "w", encoding="utf-8").write(json.dumps(posts, ensure_ascii=False, indent=2) + "\n")
PY

echo "Créé : $dir/index.html (brouillon dans posts.json)"
