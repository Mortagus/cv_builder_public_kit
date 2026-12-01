# Prompt : produire une variante de CV pour une offre

Colle le texte de l'offre dans un fichier (par exemple `offres/2026-12_societe_x.md`),
puis :

---

Voici l'offre visée : `[offres/AAAA-MM_societe.md]`.

1. Analyse l'offre : exigences indispensables, atouts, mots-clés techniques, niveau
   attendu, langue du CV attendue.
2. Compare avec ma base (`base/`) : pour chaque exigence, dis si je la couvre, avec
   quelle preuve (fiche), et à quel niveau selon `base/competences/matrice.md`. Liste
   clairement les écarts. Ne les comble pas par la formulation.
3. Propose un plan de CV : titre, résumé, expériences et projets à mettre en avant ou à
   réduire, ordre des sections, longueur (1 ou 2 pages). Attends ma validation. Si je
   t'ai demandé d'aller directement jusqu'au CV, avance, mais liste à la fin les choix
   que tu as faits à ma place (titre, éléments retirés, intitulés supposés).
4. Une fois validé, crée `rendercv/[nom]_[societe].yaml` à partir de
   `rendercv/exemple_cv.yaml`, génère le PDF (`cd rendercv && rendercv render ...`) et
   regarde les pages produites (PNG) pour vérifier la mise en page.
5. Termine par une liste de chaque affirmation du CV avec la fiche qui la justifie.

Reprends les mots-clés de l'offre seulement quand ils correspondent à quelque chose de
réel dans ma base.

---

Ensuite, fais critiquer le résultat avec l'offre :

```
/hiring-panel rendercv/rendercv_output/[Nom]_CV.pdf [offres/AAAA-MM_societe.md]
```

Et vérifie la version corrigée qu'il propose contre la base avant de reprendre quoi que
ce soit.
