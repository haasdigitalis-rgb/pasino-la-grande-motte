# Hub Pasino La Grande Motte — site statique

Hub de conversion local (démo) pour le **Pasino Partouche La Grande Motte**, conçu par **HAAS Business Booster**.
Site 100 % statique (HTML/CSS/JS vanilla), server-rendered, **AI-Ready**. Aucun build, aucune dépendance npm.

## Structure

```
index.html         Accueil (hub de contact + formulaire)
casino.html        Casino & machines à sous
restaurant.html    Restaurant Le Paz
spectacles.html    Spectacles (salle Enrico Macias)
seminaires.html    Séminaires & événements
styles.css         Feuille de style partagée (charte casino : nuit + or)
site.js            Interactions (menu, FAQ, cookies/Consent Mode, formulaire)
logo-pasino.svg    Logo
robots.txt         Allowlist robots IA (GPTBot, ClaudeBot, PerplexityBot, Google-Extended) + Sitemap
llms.txt           Description AI-Ready de l'établissement
sitemap.xml        Plan du site
vercel.json        Config Vercel (cleanUrls : /casino au lieu de /casino.html)
```

## Déploiement (Vercel)

1. Importer le repo GitHub dans Vercel.
2. **Framework Preset** : Other · **Build Command** : (vide) · **Output Directory** : `./` · **Install** : (vide).
3. Déployer. Le site est en ligne tel quel.
4. Brancher le domaine final (OVH → Vercel, CNAME `cname.vercel-dns.com`).

## ⚠️ À finaliser avant production

- **Domaine** : remplacer `pasino-la-grande-motte.fr` par le domaine réel (balises `canonical`, `og:url`, JSON-LD `@id`/`url`, `sitemap.xml`, `robots.txt`, `llms.txt`).
  ```bash
  grep -rl "pasino-la-grande-motte.fr" . | xargs sed -i '' 's#pasino-la-grande-motte.fr#LE-VRAI-DOMAINE.fr#g'   # macOS
  ```
- **Téléphone** : remplacer `04 67 00 00 00` (affiché) et `+33467000000` (lien `tel:`) par le vrai numéro.
- **WhatsApp** : remplacer `33600000000` par le vrai numéro WhatsApp.
- **Adresse exacte** : compléter l'adresse postale (placeholder « face au port de plaisance », CP 34280).
- **Formulaire** : le formulaire de contact est un stub (alerte JS). Le brancher sur un webhook (Google Sheets / Make) — voir `site.js` › `submitForm`.
- **Tracking** : ajouter le tag GTM / Google Ads / Dexem dans le `<head>` (un emplacement est commenté dans `index.html`). Le Consent Mode v2 est déjà initialisé (refus par défaut).
- **Photos** : le site fonctionne sans aucune image externe (visuels en dégradés CSS). Pour la prod, intégrer les vraies photos de l'établissement (hébergées dans le repo, pas en hotlink).
- **Mentions légales / politique de confidentialité** : créer les pages dédiées et remplacer les liens `#` (footer, RGPD du formulaire).

## AI-Ready — déjà en place (ne pas casser)

- ✅ HTML servi avec contenu texte (pas de SPA).
- ✅ `robots.txt` : allowlist GPTBot / ClaudeBot / PerplexityBot / Google-Extended + `Sitemap`.
- ✅ `llms.txt` présent.
- ✅ JSON-LD par page (`Casino` / `Restaurant` / `EventVenue`) + `FAQPage`.
- ✅ `<title>` + meta description localisés par page + canonical + Open Graph.
- ✅ FAQ visible (texte) sur chaque page.
- ✅ Bandeau **ANJ** (jeu responsable, interdit aux mineurs) présent sur toutes les pages.

**Vérif post-déploiement** : `curl -s https://LE-DOMAINE/robots.txt` et `…/llms.txt` doivent répondre ; le code source rendu (View Source) doit contenir le texte sans exécuter de JS.
