# Hub Pasino La Grande Motte — site statique

Hub de conversion local (démo) pour le Pasino Partouche La Grande Motte, conçu par HAAS Business Booster.
Site **100 % statique** (HTML/CSS), server-rendered, AI-Ready. **Aucun build, aucune dépendance.**

## Structure
```
index.html         Accueil (hub de contact)
casino.html        Casino & machines à sous
restaurant.html    Restaurant Le Paz
spectacles.html    Spectacles (salle Enrico Macias)
seminaires.html    Séminaires & événements
logo-pasino.svg    Logo Partouche
robots.txt         Allowlist robots IA (GPTBot, ClaudeBot, PerplexityBot, Google-Extended) + Sitemap
llms.txt           Description AI-Ready de l'établissement
sitemap.xml        Plan du site
vercel.json        Config Vercel (cleanUrls : /casino au lieu de /casino.html)
```

## Déploiement (Vercel)
1. Importer le repo GitHub dans Vercel.
2. **Framework Preset : Other** · **Build Command : (vide)** · **Output Directory : `./`** · **Install : (vide)**.
3. Déployer. Le site est en ligne tel quel.
4. Brancher le domaine final (OVH → Vercel, CNAME).

## ⚠️ À finaliser avant production
- Remplacer le domaine **`pasino-la-grande-motte.fr`** par le domaine réel (canonical, JSON-LD, sitemap, llms.txt).
- Remplacer le téléphone **`04 67 00 00 00`** et le WhatsApp **`33600000000`** par les vrais numéros.
- Brancher les **formulaires** (réservation, devis) à un back (ex : webhook Google Sheets) — actuellement non fonctionnels.
- Les **photos** sont hotlinkées depuis `cdn.partouche.com` / `partouche.com` — pour la prod, les ré-héberger.
