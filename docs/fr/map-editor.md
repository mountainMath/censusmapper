# Éditeur de cartes

Vous pouvez créer vos propres cartes CensusMapper, à partir de zéro ou en copiant une carte existante. Il faut un compte gratuit pour enregistrer une carte.

## Commencer une carte

- **Nouvelle carte :** choisissez **Créer** en haut de la page, puis une année de recensement. L'année ne peut pas être changée par la suite : pour cartographier une autre année, commencez une nouvelle carte ou copiez celle-ci.
- **Copier une carte :** ouvrez n'importe quelle carte et choisissez **⋮** > **Dupliquer la carte** dans le panneau latéral. C'est souvent la façon la plus rapide de commencer : trouvez une carte proche de ce que vous voulez et modifiez-la.
- **Modifier votre carte :** ouvrez-la et choisissez **⋮** > **Modifier la carte**, ou allez dans **Mes cartes** dans votre [profil](https://censusmapper.ca/profile?lang=fr).

Si vous commencez une carte sans être connecté, CensusMapper vous demande de vous connecter au moment d'enregistrer, puis récupère votre travail.

La première fois que vous ouvrez l'éditeur, une courte visite guidée vous le présente. Vous pouvez la relancer avec **Tutoriel** > **Commencer le tutoriel**.

## Choisir les données

L'onglet **Données** définit ce que montre la carte.

### Type de carte

| Type de carte | Montre |
|---|---|
| Choroplèthe | Une valeur par région, comme une proportion ou une médiane |
| Multi-choroplèthe | Plusieurs valeurs apparentées, avec des boutons pour passer de l'une à l'autre |
| Catégorie | La plus grande de plusieurs catégories dans chaque région |
| Tricolore | Le mélange de trois proportions, comme trois groupes d'âge, sous forme d'un mélange de trois couleurs |
| Bivariée | Deux valeurs à la fois, sur une grille de couleurs à deux axes |

### Variables du recensement

L'arbre des variables présente toutes les variables du recensement de l'année, regroupées par sujet. Utilisez **Rechercher des variables…** pour en trouver une, puis cliquez sur **+** pour l'ajouter à votre formule. Certaines variables existent en versions pour le total, les hommes et les femmes; **+** vous laisse alors choisir.

Chaque variable du recensement a un code, comme `v_CA21_1` pour la population de 2021. Dans la formule, les codes connus sont affichés en bleu et les codes inconnus en rouge. Placez le curseur sur un code pour voir de quoi il s'agit.

### La formule

La **Chaîne de fonction** est la formule qui calcule la valeur de la carte pour chaque région à partir des variables du recensement. Par exemple, la proportion de ménages locataires est le nombre de ménages locataires divisé par le nombre total de ménages :

```
v_CA21_4239 / v_CA21_4237
```

Les formules peuvent utiliser l'arithmétique, des conditions et des fonctions propres aux données du recensement, comme des indices de diversité, des coefficients de Gini et des médianes calculées à partir de données groupées. La [référence des chaînes de fonction](https://censusmapper.ca/tutorial/function-strings?lang=fr) les présente toutes, avec des exemples.

Après avoir modifié la formule, cliquez sur **Mettre à jour la carte** pour voir le résultat.

Les **Variables personnalisées** donnent un nom à une partie de la formule, ce qui rend les longues formules plus lisibles. Cochez **Afficher dans l'infobulle** pour afficher la valeur d'une variable quand on clique sur une région.

Le **Format des données** détermine comment les valeurs sont affichées : nombre, pourcentage, montant en dollars, etc.

Les **Sources de données** permettent d'utiliser dans une même carte des variables de plus d'un jeu de données.

## Couleurs

L'onglet **Style** définit les couleurs et les seuils qui les séparent. Choisissez une palette ou créez la vôtre, choisissez le nombre de paliers de couleur et l'emplacement des seuils : à intervalles égaux, avec le même nombre de régions dans chaque palier, ou aux valeurs que vous saisissez.

Choisissez des seuils qui conviennent à l'ensemble du pays, pas seulement à la région affichée à l'écran. Les lecteurs peuvent rééquilibrer les couleurs pour leur propre vue.

## Description

L'onglet **Description** sert à expliquer votre carte : ce qu'elle montre, comment la valeur est calculée et ce qu'elle a d'intéressant. Les cartes accompagnées d'une bonne description sont davantage lues et partagées.

La barre d'outils offre des titres, du texte en gras et en italique, et des listes. Vous pouvez aussi :

- insérer un lien qui amène les lecteurs à l'emplacement actuel de la carte;
- ajouter des graphiques, comme un histogramme, un nuage de points ou un diagramme à barres, qui montrent les régions affichées sur la carte et les mettent en évidence au survol.

## Enregistrer

Cliquez sur **Enregistrer**. CensusMapper vérifie d'abord la carte. Un titre manquant ou une erreur dans la formule doivent être corrigés avant d'enregistrer. Les suggestions, comme ajouter une description ou un emplacement par défaut, peuvent être ignorées avec **Enregistrer quand même**.

Utilisez les boutons d'emplacement à côté de l'année de recensement pour définir l'**emplacement par défaut** de la carte : l'endroit où elle s'ouvre quand quelqu'un suit un lien sans emplacement.

Pour créer une variante d'une carte déjà enregistrée, choisissez **⋮** > **Enregistrer comme copie**.

## Qui peut voir votre carte

Le badge à côté du titre détermine la visibilité de la carte :

| Visibilité | Qui la voit |
|---|---|
| **Privée** | Vous seulement |
| **Partagée** | Toute personne qui a son lien secret |
| **Publique** | Toute personne qui a son lien |
| **Publiée** | Tout le monde; elle figure sous Toutes et dans les résultats de recherche |

Les nouvelles cartes sont privées au départ. Si un lien partagé a circulé plus que vous ne le souhaitez, utilisez le bouton de régénération à côté; l'ancien lien cesse alors de fonctionner.

## Gérer vos cartes

**Mes cartes**, dans votre [profil](https://censusmapper.ca/profile?lang=fr), présente toutes vos cartes avec leur visibilité. De là, vous pouvez les ouvrir, les modifier, les supprimer et copier leurs liens de partage. Vous pouvez aussi supprimer une carte dans l'éditeur, sous **⋮** > **Zone de danger**.

Des assistants d'IA peuvent préparer des cartes pour vous; voir [Serveur MCP](mcp.md). Ces cartes sont privées au départ, et c'est ici que vous les publiez.
