# Signaler un problème

Les signalements (*issues*) sont publics. N'y mettez jamais votre clé API, vos mots de passe ni de données privées.

Les signalements se font sur [GitHub](https://github.com/mountainMath/censusmapper/issues/new/choose), en anglais ou en français.

## Où publier

- **Feedback** (commentaires) : quelque chose s'est brisé, s'est comporté de façon inattendue ou était difficile à comprendre sur le site, dans l'éditeur de cartes, l'API ou le serveur MCP. Si vous ne savez pas quel formulaire choisir, utilisez celui-ci.
- **Data problem** (problème de données) : une valeur, une limite ou une variable semble erronée ou manquante. [Comprendre les données du recensement](census-data.md) explique l'arrondissement, la suppression et les changements de limites, qui ressemblent souvent à des erreurs.
- **Feature request** (suggestion) : quelque chose que vous aimeriez que CensusMapper fasse.
- **[Discussions](https://github.com/mountainMath/censusmapper/discussions)** : questions sur la façon de faire quelque chose, et idées encore à l'état d'ébauche.
- **[Signalements cancensus](https://github.com/mountainMath/cancensus/issues)** : tout ce qui concerne le package R cancensus.

## Ce qui rend un signalement utile

1. **Un lien.** L'adresse de la carte comprend le jeu de données, la variable et la vue, ce qui suffit souvent à reproduire un problème.
2. **La région et le jeu de données.** Indiquez l'année de recensement et la région, ainsi que le niveau géographique si vous le connaissez.
3. **Ce que vous essayiez de faire, et ce à quoi vous vous attendiez.** Si vous avez comparé avec Statistique Canada, ajoutez un lien vers le tableau utilisé.
4. **Une capture d'écran.** Glissez-la directement dans le formulaire.

## Et ensuite

Les nouveaux signalements reçoivent l'étiquette `triage` jusqu'à ce qu'ils aient été examinés. Si un problème vient des données sources plutôt que de CensusMapper, il reçoit l'étiquette `upstream` avec une explication. Quand une correction est faite, il reçoit l'étiquette `fixed-pending-release`, et le signalement est fermé une fois la correction en ligne.
