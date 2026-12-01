# Prompt : remplir la base à partir d'un ancien CV

À utiliser dans Claude Code (ou Codex), depuis la racine de ton projet, avec le
`CLAUDE.md` du kit en place. Remplace les chemins entre crochets.

---

Lis mon ancien CV `[docs/ancien_cv.pdf]` et mon profil LinkedIn exporté
`[docs/linkedin.pdf]` (s'il existe).

Découpe leur contenu dans la base `base/` en suivant les modèles :

- une fiche par employeur dans `base/experiences/` (modèle `_modele_experience.md`) ;
- une fiche par projet ou mission client dans `base/projets/` (modèle `_modele_projet.md`) ;
- les compétences dans `base/competences/matrice.md` ;
- la formation, les certifications et les langues dans `base/formation.md`.

Règles :

- Recopie seulement ce qui est écrit dans les documents. N'ajoute aucun fait.
- Tout ce que les modèles demandent et que les documents ne disent pas : `[ADD: ...]`.
- Pour la matrice, ne déduis pas les niveaux : mets « à évaluer » et je les fixerai.
- Signale les incohérences entre les documents (dates, intitulés) au lieu de choisir.

Quand c'est fait, donne-moi la liste des `[ADD: ...]` groupés par fiche, sous forme de
questions, en commençant par celles qui comptent le plus pour un CV (dates, intitulés,
ce que j'ai fait personnellement, résultats).
