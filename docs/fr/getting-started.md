# Premiers pas

CensusMapper présente les données du recensement canadien sur des cartes interactives. Chaque carte porte sur un sujet, comme la proportion de locataires, le revenu médian ou l'âge de la population, pour toutes les régions, du Canada entier jusqu'aux pâtés de maisons. Tout le monde peut créer des cartes, et bon nombre d'entre elles sont faites par des utilisateurs de CensusMapper.

## Trouver une carte

[censusmapper.ca](https://censusmapper.ca/?lang=fr) s'ouvre sur une carte en vedette. Pour en trouver d'autres, cliquez dans la barre de recherche en haut de la page :

- **En vedette** : des cartes choisies par l'équipe de CensusMapper. Un bon point de départ.
- **Toutes** : toutes les cartes publiées.
- **Mes cartes** : les cartes que vous avez créées et celles que vous avez ouvertes récemment depuis la recherche.

Tapez dans la barre de recherche pour chercher dans les titres des cartes. Le bouton de filtre à côté limite les résultats à une année de recensement.

## Se déplacer

Faites glisser la carte pour la déplacer, et utilisez la molette ou pincez pour zoomer. Les boutons en haut à gauche de la carte permettent de :

- chercher un lieu ou une adresse (**Rechercher une région…**),
- zoomer, faire pivoter la carte et aller à votre position,
- passer en plein écran,
- afficher ou masquer les couches de fond comme les routes, les bâtiments et les noms de lieux (**Couches de la carte**).

La carte montre de grandes régions quand vous êtes loin, et des régions de plus en plus petites à mesure que vous zoomez : les provinces, puis les divisions de recensement et les régions métropolitaines, puis les municipalités, les secteurs de recensement et enfin les aires de diffusion, les plus petites régions pour lesquelles toutes les données du recensement sont disponibles.

L'adresse dans la barre d'adresse de votre navigateur suit ce que vous regardez : vous pouvez l'ajouter à vos favoris ou l'envoyer à quelqu'un, qui verra la même vue.

## Lire une carte

Le panneau latéral affiche le titre de la carte, l'année de recensement, son auteur et un graphique des valeurs pour les régions à l'écran. En dessous, l'auteur explique habituellement ce que montre la carte.

- **Survolez** une région pour la mettre en évidence sur la carte et dans le graphique. Survolez une barre du graphique pour mettre en évidence les régions correspondantes sur la carte.
- **Cliquez** sur une région pour voir ses détails : son nom et son type, la valeur de la carte, sa population, ses logements et ses ménages, ainsi que les valeurs des variables du recensement utilisées par la carte (**Toutes les variables…**). Cliquez de nouveau sur la région pour fermer.

La **légende** en bas de la carte indique quelle couleur correspond à quelles valeurs. L'anneau à côté montre combien de régions à l'écran tombent dans chaque couleur. Si la plupart des régions partagent une ou deux couleurs, cliquez sur l'anneau (**Rééquilibrer les couleurs**) pour répartir les couleurs uniformément entre les régions affichées. Cliquez de nouveau pour revenir aux couleurs d'origine de la carte.

Certaines cartes présentent plusieurs variables apparentées, par exemple la population de différents groupes d'âge. Des boutons dans le panneau latéral permettent de passer de l'une à l'autre.

Les régions sans données sont affichées en **gris foncé**. Voir [Comprendre les données du recensement](census-data.md) pour savoir pourquoi des données peuvent manquer.

## Partager et utiliser une carte

Le panneau latéral comporte un bouton **Partager** pour envoyer un lien par courriel ou sur les réseaux sociaux. Une carte privée ne peut pas être partagée tant que son propriétaire ne l'a pas rendue publique.

Le menu **⋮** en haut du panneau latéral offre d'autres options :

- **Dupliquer la carte** : créer votre propre copie de la carte dans l'[éditeur de cartes](map-editor.md), par exemple pour changer les couleurs ou montrer une autre région.
- **Télécharger les données affichées** : télécharger les données de toutes les régions à l'écran en format CSV (dans un fichier ZIP avec une description et la licence) ou JSON. Il faut être connecté, ce qui est gratuit.
- **Code R pour cette vue (cancensus)** : du code R qui télécharge les mêmes données avec le package [cancensus](https://mountainmath.github.io/cancensus/) et recrée la carte. Voir [API](api.md).
- **Modifier la carte** : pour vos propres cartes.

## Langue

CensusMapper est offert en français et en anglais. Pour passer au français, ajoutez `?lang=fr` à l'adresse, par exemple [censusmapper.ca/?lang=fr](https://censusmapper.ca/?lang=fr). CensusMapper retient votre choix. Les titres et les descriptions des cartes sont rédigés par leurs auteurs, habituellement dans une seule langue.

## Sur un téléphone

Sur les petits écrans, le panneau latéral devient un panneau au bas de l'écran. Faites-le glisser vers le haut pour voir le graphique et la description, et vers le bas pour voir davantage la carte.

## Visite guidée

Pour une courte visite de la vue de la carte, choisissez **Tutoriel** > **Commencer le tutoriel** en haut de la page.
