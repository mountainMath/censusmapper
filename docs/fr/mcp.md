# Serveur MCP

CensusMapper a un serveur [MCP](https://modelcontextprotocol.io) qui permet à des assistants d'IA comme Claude de chercher des variables et des régions du recensement, de télécharger des données du recensement, de trouver des cartes CensusMapper existantes et de préparer de nouvelles cartes pour vous.

## Connexion

L'adresse du serveur est :

```
https://censusmapper.ca/mcp
```

Il utilise le transport HTTP en continu (*streamable HTTP*). Ajoutez-le à n'importe quel client MCP qui accepte l'adresse d'un serveur.

**Claude Code :**

```
claude mcp add --transport http censusmapper https://censusmapper.ca/mcp
```

**Claude (claude.ai ou l'application de bureau) :** ajoutez un connecteur personnalisé avec l'adresse ci-dessus.

La plupart des outils fonctionnent sans clé API (voir plus bas). Pour utiliser votre clé, votre client doit l'envoyer dans un en-tête `X-Api-Key`. Dans Claude Code :

```
claude mcp add --transport http censusmapper https://censusmapper.ca/mcp \
  --header "X-Api-Key: VOTRE_CLE_API"
```

Votre clé se trouve dans la section **Accès API** de votre [profil](https://censusmapper.ca/profile?lang=fr). Ne collez pas votre clé dans une conversation : la conversation peut être conservée, et l'assistant n'a pas besoin de la voir.

## Ce qui fonctionne sans clé

| Sans clé | Clé requise |
|---|---|
| Lister les jeux de données, chercher des variables et des régions, parcourir la hiérarchie des variables, estimer les coûts | Limites géographiques des régions (GeoJSON) |
| Données du recensement, pour les requêtes jusqu'à 200 points API | Données du recensement au-delà de 200 points API |
| Chercher des cartes publiques, lire les cartes publiques et leur code R | Lister vos propres cartes |
| | Créer et modifier des cartes |

Une requête de données coûte un point par région et par variable : 20 régions × 10 variables, par exemple, coûtent 200 points. Les limites géographiques coûtent 5 points par région (20 en haute résolution). Voir [API](api.md) pour le quota de votre compte.

## Créer des cartes avec un assistant

Avec une clé API, un assistant peut créer des cartes et modifier vos cartes existantes. Cette option est désactivée par défaut. Pour l'activer, allez à **Accès API** dans votre [profil](https://censusmapper.ca/profile?lang=fr) et cochez **Permettre aux outils d'IA et aux scripts de modifier mes cartes avec ce jeton**.

Même alors, l'assistant peut seulement :

- créer des cartes **privées**;
- modifier le contenu de vos cartes (variables, formule, couleurs, description).

Il ne peut ni publier, ni partager, ni supprimer une carte. C'est vous qui le faites dans l'[éditeur de cartes](map-editor.md), qui est aussi l'endroit où vérifier l'ébauche avant que d'autres la voient. Chaque clé peut apporter jusqu'à 200 modifications de cartes par jour.

## Exemples de demandes

- « Quelle proportion des ménages de Montréal sont locataires? Montre-moi les résultats par secteur de recensement. »
- « Trouve des cartes CensusMapper sur les déplacements à vélo pour se rendre au travail. »
- « Fais une carte du revenu médian des ménages par aire de diffusion pour la région de Vancouver en 2021. »
- « Donne-moi le code R pour reproduire cette carte : https://censusmapper.ca/maps/… »

Le serveur demande à l'assistant de chercher d'abord des cartes existantes et de vous en suggérer quelques-unes pertinentes à la fin de sa réponse.

## Outils

| Outil | Rôle |
|---|---|
| `list_datasets` | Liste les jeux de données du recensement disponibles (CA21, CA16…) |
| `search_variables` | Cherche des variables du recensement (vecteurs) par mot-clé |
| `search_regions` | Cherche des régions par nom et renvoie leurs identifiants |
| `get_child_vectors` | Liste les variables situées sous une variable dans la hiérarchie |
| `estimate_cost` | Indique le coût d'une requête de données en points API |
| `get_census_data` | Télécharge les valeurs du recensement pour des régions |
| `get_geo_boundaries` | Télécharge les limites géographiques des régions en GeoJSON |
| `search_maps` | Cherche des cartes CensusMapper publiques |
| `get_map` | Lit les paramètres d'une carte |
| `list_my_maps` | Liste vos propres cartes, y compris les cartes privées |
| `create_map` | Crée une nouvelle carte privée |
| `update_map` | Modifie une de vos cartes |
| `get_map_r_code` | Écrit du code R qui télécharge les données d'une carte avec [cancensus](https://mountainmath.github.io/cancensus/) et les recalcule |
| `get_skill` | Donne à l'assistant des directives détaillées pour créer des cartes ou analyser les données du recensement en R |

## Une mise en garde

Les assistants font des erreurs. Vérifiez les chiffres importants sur la carte ou dans les données elles-mêmes. Les titres et les descriptions des cartes sont rédigés par des utilisateurs de CensusMapper; l'assistant les traite comme de l'information, et leurs chiffres n'ont pas été vérifiés.
