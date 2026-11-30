# Comprendre les données du recensement

Certaines choses qui ressemblent à des erreurs viennent de la façon dont Statistique Canada publie les données du recensement.

## Arrondissement aléatoire

Les chiffres sont arrondis au hasard à un multiple de 5 (ou de 10 dans certains tableaux) pour protéger la confidentialité. La somme des sous-totaux peut ne pas correspondre exactement au total, et les petits chiffres peuvent apparaître comme 0 ou 5.

## Suppression

Les données des régions où la population est très petite, ou dont le taux de réponse est faible, sont supprimées. Ces régions apparaissent comme manquantes (NA) plutôt que comme zéro.

## Changements de limites

Les limites géographiques changent d'un recensement à l'autre. Une région qui porte le même nom peut couvrir un territoire différent selon l'année de recensement, et une comparaison directe entre les années peut donc être trompeuse.

## Échantillon ou dénombrement complet

Certaines variables proviennent du dénombrement complet du recensement, d'autres de l'échantillon du questionnaire détaillé. Les estimations fondées sur l'échantillon comportent une erreur d'échantillonnage, plus grande pour les petites régions.

## Définitions qui changent

Les définitions et les catégories des variables changent d'un recensement à l'autre. Vérifiez la définition pour chaque année avant de comparer.

## Dans CensusMapper

**Les valeurs manquantes** sont affichées en gris foncé sur la carte, et comme *N/A* quand vous cliquez sur une région. Une valeur est manquante quand Statistique Canada l'a supprimée, ou quand la formule de la carte ne peut pas être calculée pour cette région, par exemple une proportion de zéro ménage.

**Ce que signifie une variable :** cliquez sur une région et ouvrez **Toutes les variables…** pour voir les variables du recensement utilisées par la carte, avec la place de chacune dans la hiérarchie des sujets du recensement. Dans l'[éditeur de cartes](map-editor.md), l'arbre des variables présente toutes les variables d'une année de recensement. Pour les définitions exactes, consultez le [Dictionnaire, Recensement de la population, 2021](https://www12.statcan.gc.ca/census-recensement/2021/ref/dict/index-fra.cfm) de Statistique Canada, ou le dictionnaire de l'année qui vous intéresse.

**Comparer des années de recensement :** une carte présente une seule année de recensement. Avant de comparer deux cartes d'années différentes, vérifiez que les variables ont la même définition et que les régions comparées ont conservé leurs limites.

Vous pensez toujours qu'une valeur est erronée? [Signalez-la](reporting.md), même en cas de doute.
