# Kit CV : une base de faits, des CV générés

> Construis un CV adapté à chaque offre avec un agent IA (Claude Code, Codex...),
> sans qu'il invente quoi que ce soit, et obtiens un PDF propre grâce à
> [RenderCV](https://github.com/rendercv/rendercv).

**On n'écrit pas un CV, on écrit une base de faits.** Chaque CV est ensuite une
sélection de cette base, adaptée à une offre précise. L'agent IA t'aide à remplir la
base, à choisir ce qui sert l'offre et à générer le PDF, mais il a des règles
explicites : rien dans le CV qui ne figure pas dans la base.

```text
ancien CV, justificatifs ──▶ base/ (faits)  ──┐
                                              ├──▶ rendercv/mon_cv.yaml ──▶ PDF
offre visée (offres/) ────────────────────────┘
```

<p align="center">
  <img src="assets/apercu_exemple.png" alt="Aperçu d'un CV généré avec le thème bandeau (personne fictive)" width="600">
</p>

Le kit vient d'un projet personnel. Il ne contient aucune donnée réelle : la personne
du fichier d'exemple (Camille Exemple) est fictive. Le kit et ses fichiers sont en
français.

## Pourquoi cette méthode

- **Un CV par offre, sans tout réécrire.** La base contient tout (projets, technos,
  contexte, chiffres). Le CV n'en garde que ce qui sert l'offre visée.
- **Un CV honnête et défendable.** Chaque ligne du CV doit pouvoir être retrouvée dans
  la base. En entretien, on ne se fait pas piéger par une compétence gonflée.
- **Un garde-fou contre l'IA.** Un agent qui rédige un CV a tendance à inventer des
  chiffres, des titres et des compétences « qui sonnent bien ». Avec une base de faits et
  des règles explicites (`CLAUDE.template.md`), il n'a plus le droit de le faire.
- **La mise en forme séparée du contenu.** Le rendu PDF est fait par un outil (RenderCV),
  pas par un service en ligne : pas d'abonnement, pas de dépendance, un fichier texte
  versionnable.

## Contenu du kit

| Chemin | Rôle |
|---|---|
| `CLAUDE.template.md` | Instructions pour l'agent IA (premier lancement, déroulé, règles, notes RenderCV). À copier en `CLAUDE.md` (ou `AGENTS.md`) dans ton projet |
| `DEPENDANCES.md` | Liste des outils nécessaires, avec les commandes pour vérifier et installer |
| `scripts/verifier_dependances.sh` | Vérifie les dépendances (n'installe rien) |
| `base/` | Squelette de la base de faits : identité, résumés, expériences, projets, compétences, formation |
| `docs/` | Tes justificatifs et ton ancien CV (ignoré par git, sauf le dossier lui-même) |
| `offres/` | Le texte des offres visées, un fichier par offre |
| `rendercv/exemple_cv.yaml` | CV d'exemple (personne fictive, en français) |
| `rendercv/bandeau/` | Thème RenderCV : bandeau gris en en-tête, titres de section dans des barres arrondies, A4 |
| `prompts/` | Prompts réutilisables : extraire un ancien CV, adapter à une offre, se situer sur le marché |
| `assets/` | Aperçu du CV d'exemple, utilisé par ce README |
| `.gitignore` | Exclut les PDF générés et les justificatifs |

## Démarrage rapide avec un agent IA

```bash
git clone https://github.com/Mortagus/cv_builder_public_kit.git ~/projects/mon-cv
cd ~/projects/mon-cv
rm -rf .git                         # repartir d'un historique vierge (ton CV ne doit pas pointer vers ce dépôt)
mv CLAUDE.template.md CLAUDE.md     # ou AGENTS.md pour Codex
claude                              # ou codex
```

Puis dis simplement : « Aide-moi à faire mon CV. » Au premier lancement, l'agent vérifie
les dépendances (et propose d'installer ce qui manque), teste le rendu, te pose quelques
questions de profil, puis te guide étape par étape. Dépose ton ancien CV dans `docs/` et
les offres qui t'intéressent dans `offres/`.

La suite de ce README décrit les mêmes étapes, pour les faire à la main ou comprendre
ce que fait l'agent.

## Mode d'emploi

### 1. Créer son projet

```bash
git clone https://github.com/Mortagus/cv_builder_public_kit.git ~/projects/mon-cv
cd ~/projects/mon-cv
rm -rf .git
mv CLAUDE.template.md CLAUDE.md     # ou AGENTS.md pour Codex
```

Si tu versionnes avec git (`git init`) : **dépôt privé**. Ton CV contient tes coordonnées, et tes
justificatifs peuvent contenir des données sensibles (voir « Pièges » plus bas).

### 2. Remplir la base (`base/`)

C'est l'étape longue, et la plus utile. Une fiche par employeur, une fiche par projet
(ou mission client), une matrice de compétences.

- Pars de ce que tu as : ancien CV, profil LinkedIn, offres auxquelles tu as répondu.
  Le prompt `prompts/01_extraire_ancien_cv.md` aide à faire le premier découpage.
- Écris **trop**, pas trop peu : contexte, taille de l'équipe, ce que *tu* as fait
  (pas l'équipe), les difficultés, les résultats. La base n'est pas le CV.
- Ce que tu ne sais plus (dates exactes, intitulé officiel) : note `[ADD: ...]` et
  vérifie (contrat, fiche de paie, historique de carrière officiel).
- Dans la matrice, distingue **niveau** (maîtrise) et **années** (exposition). Avoir
  croisé une techno pendant 5 ans ne veut pas dire 5 ans de pratique.

### 3. Installer RenderCV

RenderCV transforme un fichier YAML en PDF (via Typst). Il s'installe de façon isolée
avec `uv`, sans toucher au Python du système. Détails, versions et dépendances
optionnelles : `DEPENDANCES.md`.

```bash
./scripts/verifier_dependances.sh            # ce qui est présent ou manquant
uv tool install "rendercv[full]==2.8"        # si rendercv manque
```

### 4. Générer le CV

```bash
cd rendercv
rendercv render exemple_cv.yaml
```

Le PDF (et des PNG par page) sortent dans `rendercv/rendercv_output/`. Ensuite, copie
l'exemple (`cp exemple_cv.yaml mon_cv.yaml`) et remplace son contenu par une sélection
de ta base. Un fichier YAML par variante (par offre, ou par type de poste).

Le thème utilisé est choisi dans le YAML (`design: theme: bandeau`). RenderCV fournit
aussi ses propres thèmes (`classic`, `sb2nov`, `moderncv`, `engineeringresumes`...) :
change juste le nom pour les essayer.

### 5. Faire critiquer le CV

Le skill Claude Code **`/hiring-panel`** (gratuit, licence MIT) fait relire le CV par
sept juges qui cherchent à le rejeter (filtre ATS, recruteur, manager, CEO, autre
candidat...), puis propose une version corrigée :
<https://github.com/alexyc9381/hiring-panel-skill>

Retours d'expérience :

- **Donne-lui le texte d'une vraie offre.** Sans offre, les verdicts restent vagues.
- **Vérifie ce qu'il affirme.** Il s'est déjà trompé (par exemple, il a vu un
  chevauchement de dates qui n'existait pas).
- **Ne reprends pas sa version corrigée telle quelle.** Compare-la à ta base : tout ce
  qui n'y figure pas est inventé.
- Ses résultats (dossier `.hiring-panel/`) contiennent ton CV : exclus-les de git.

## Pièges rencontrés

- **Justificatifs scannés** : certains documents (attestations du Forem, de l'ONEm,
  fiches de paie...) contiennent ton **numéro de registre national**. Ne les commite
  pas, ne les envoie pas à un service en ligne, et ne recopie jamais ce numéro dans la
  base. Une fois poussé sur GitHub, un fichier reste accessible par l'identifiant du
  commit même après l'avoir retiré de l'historique.
- **Années de compétences gonflées** : certaines sociétés de consultance demandent de
  « jouer le jeu ». Garde des chiffres que tu peux défendre en entretien.
- **Projets de formation et projets assistés par IA** : ils comptent, mais présente-les
  pour ce qu'ils sont. Un projet généré en grande partie par un agent ne prouve pas que
  tu maîtrises la techno ; il prouve que tu sais piloter un agent.
- **Données personnelles** (date de naissance, état civil, nationalité, photo) : les avis
  divergent. Décide variante par variante, selon ce que demande l'employeur.
- **Mises en page sur deux colonnes, tableaux, icônes à la place du texte** : certains
  filtres ATS les lisent mal. Le thème `bandeau` reste sur une seule colonne de texte.

## Limites connues du thème `bandeau`

- Il n'a pas de `__init__.py` : RenderCV **ignore les réglages `design`** (marges,
  couleurs, format du téléphone). Pour les changer, modifie directement
  `rendercv/bandeau/Preamble.j2.typ` (couleurs en tête de fichier, marges dans
  `#set page`).
- Le champ `phone` natif s'affiche au format national. Pour un format international, le
  téléphone est déclaré en `custom_connections` (voir l'exemple). RenderCV refuse les
  liens `tel:`, d'où `url:` vide.
- La hauteur du bandeau gris est fixe (4 cm, dans `header-band`). Si tu ajoutes des
  lignes de contact, augmente-la.
- Les titres d'entrée sont « collants » : un employeur ne reste jamais seul en bas de page.
- La date est affichée avant le lieu, dans la colonne de gauche.

## Licence

[MIT](LICENSE) : tu peux réutiliser, modifier et redistribuer le kit librement, en
conservant la mention de copyright.
