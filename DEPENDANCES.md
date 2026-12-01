# Dépendances

Liste complète de ce dont le kit a besoin. `scripts/verifier_dependances.sh` vérifie
tout en une commande et affiche ce qui manque.

Un agent IA peut installer ce qui manque **dans cette liste**, avec les commandes
ci-dessous, après une confirmation de la personne. Il n'installe rien d'autre sans
demander, et jamais avec `sudo` ou `pip install --user`.

## Obligatoires

| Outil | Version testée | Rôle | Vérifier | Installer |
|---|---|---|---|---|
| `uv` | 0.13 | Installe RenderCV dans un environnement isolé (sans toucher au Python du système) | `uv --version` | `curl -LsSf https://astral.sh/uv/install.sh \| sh` (Linux, macOS, WSL) ; Windows : `powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 \| iex"` |
| `rendercv[full]` | 2.8 | Génère le PDF à partir du YAML (embarque Typst et les polices) | `rendercv --version` | `uv tool install "rendercv[full]==2.8"` |
| Accès internet (premier rendu) | | Typst télécharge le paquet `@preview/fontawesome:0.6.0` (icônes de l'en-tête) au premier rendu, puis le garde en cache | `rendercv render rendercv/exemple_cv.yaml` | Aucune action : relancer une fois en ligne |

Notes :

- Le thème `bandeau` dépend de l'API des templates de RenderCV 2.8. Une autre version
  peut casser le rendu : en cas d'erreur de template, revenir à
  `uv tool install --force "rendercv[full]==2.8"`.
- Après l'installation de `uv`, ouvrir un nouveau terminal (ou `source ~/.local/bin/env`)
  pour que `uv` et `rendercv` soient dans le `PATH`.
- Désinstaller : `uv tool uninstall rendercv`.

## Optionnelles

| Outil | Rôle | Vérifier | Installer |
|---|---|---|---|
| Skill `/hiring-panel` (Claude Code) | Critique du CV par sept juges, puis version corrigée. Gratuit, licence MIT, non fait par Anthropic. Consomme du quota du forfait Claude (8 appels de sous-agents par passage) | présence de `~/.claude/skills/hiring-panel/SKILL.md` | Dans Claude Code : `/plugin marketplace add alexyc9381/hiring-panel-skill` puis `/plugin install hiring-panel-skill@hiring-panel-skill`, ou `git clone https://github.com/alexyc9381/hiring-panel-skill` puis copier `skills/hiring-panel` dans `~/.claude/skills/`. Ouvrir une nouvelle session ensuite |
| `pdftotext` (paquet `poppler-utils`) | Lire un ancien CV en PDF quand l'agent ne lit pas les PDF lui-même (Claude Code les lit nativement) | `pdftotext -v` | Debian/Ubuntu : `sudo apt install poppler-utils` (demande `sudo` : la personne le lance elle-même) ; macOS : `brew install poppler` |
| `git` | Versionner son projet (dépôt **privé**) | `git --version` | Gestionnaire de paquets du système |
