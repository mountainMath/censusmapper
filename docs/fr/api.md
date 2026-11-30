# API

L'API de CensusMapper fournit des données et des limites géographiques du recensement à des scripts et à des programmes. La plupart des gens l'utilisent au moyen du package R [cancensus](https://mountainmath.github.io/cancensus/) ou du package Python pycancensus plutôt que de l'appeler directement.

## Obtenir une clé API

1. [Créez un compte](https://censusmapper.ca/auth/register?lang=fr) CensusMapper gratuit ou connectez-vous.
2. Ouvrez votre [profil](https://censusmapper.ca/profile?lang=fr#api-access) et allez à **Accès API**. Votre clé (le profil l'appelle un *jeton*) est créée la première fois que vous ouvrez cette section. Elle commence par `CensusMapper_`.
3. Utilisez **Afficher** ou **Copier** pour obtenir la clé.

Gardez votre clé secrète : quiconque la possède peut faire des requêtes en votre nom. Si elle a été divulguée, utilisez **Régénérer le jeton** sur la même page. L'ancienne clé cesse immédiatement de fonctionner; mettez donc vos scripts à jour avec la nouvelle.

## Utiliser votre clé en R ou en Python

Installez la clé une seule fois, pour qu'elle soit disponible dans chaque session sans figurer dans votre code :

```r
library(cancensus)
set_cancensus_api_key("VOTRE_CLE_API", install = TRUE)
```

```python
import pycancensus
pycancensus.set_api_key("VOTRE_CLE_API", install=True)
```

La section **Accès API** de votre profil présente le même code avec votre clé déjà insérée.

cancensus conserve les données téléchargées dans un cache, et les requêtes auxquelles il peut répondre à partir du cache sont gratuites. Par défaut, le cache est un dossier temporaire vidé à la fermeture de R. Définissez un dossier permanent pour éviter de télécharger les mêmes données à nouveau :

```r
set_cancensus_cache_path("~/cancensus_cache", install = TRUE)
```

## Préparer une requête

La [page API](https://censusmapper.ca/api?lang=fr) de CensusMapper vous aide à préparer une requête. Choisissez des régions sur la carte et des variables dans l'arbre des variables du recensement, et elle écrit le code cancensus (R) ou pycancensus (Python) correspondant. Une fois connecté, vous pouvez aussi vérifier le coût de la requête et télécharger les données en format CSV ou GeoJSON.

Sur une carte, le menu du panneau latéral offre **Code R pour cette vue (cancensus)**, qui écrit du code R pour télécharger les données de la zone affichée et recalculer les valeurs de la carte.

## Points API et quotas

Chaque requête de données coûte des points API :

| Requête | Coût |
|---|---|
| Données du recensement | 1 point par région et par variable |
| Limites géographiques | 5 points par région |
| Limites détaillées (`resolution = "high"`) | 20 points par région |

Par exemple, 10 variables pour les quelque 800 aires de diffusion d'une ville de taille moyenne coûtent environ 8 000 points. Lister les jeux de données, chercher des variables et des régions et vérifier les coûts est gratuit.

Un compte gratuit peut utiliser **100 000 points par jour** et **1 000 000 de points par mois**. Votre profil indique combien de points vous avez utilisés aujourd'hui, ce mois-ci et au total. Une fois la limite atteinte, les requêtes échouent avec l'erreur *Access denied, API limit exceeded* jusqu'au jour ou au mois suivant.

Certaines limites s'appliquent à chaque requête : au plus 50 000 limites géographiques par requête, et au plus 1 000 000 de régions pour les données.

CensusMapper n'est pas conçu pour le téléchargement massif de nombreuses variables pour des provinces entières ou l'ensemble du Canada. Pour cela, téléchargez les données directement auprès de [Statistique Canada](https://www12.statcan.gc.ca/census-recensement/index-fra.cfm).

## Télécharger à partir d'une carte

Une fois connecté, le menu de la carte offre **Télécharger les données affichées (CSV, ZIP)** et **Télécharger les données affichées (JSON)**. Ces options téléchargent les données des régions à l'écran sans utiliser de points API. Le fichier ZIP comprend une description des données et leur licence.

## Appeler l'API directement

Si vous n'utilisez ni cancensus ni pycancensus, voici les principaux points d'accès. Tous se trouvent sous `https://censusmapper.ca`.

| Point d'accès | Clé requise | Renvoie |
|---|---|---|
| `GET /api/v1/list_datasets` | Non | Les jeux de données disponibles |
| `GET /api/v1/vector_info/{dataset}.csv` | Non | Les variables d'un jeu de données |
| `GET /data_sets/{dataset}/place_names.csv` | Non | Les régions nommées et leurs identifiants |
| `GET /api/v1/calculate` | Non | Le coût d'une requête et, avec une clé, vos points restants |
| `POST /api/v1/data.csv` | Oui | Les données du recensement en CSV |
| `POST /api/v1/geo.geojson` | Oui | Les limites géographiques en GeoJSON |

Pour les données et les limites, envoyez la clé dans le champ `api_key` du corps de la requête, avec `dataset`, `level`, `regions` (par exemple `{"CMA": ["59933"]}` pour la région de Vancouver) et, pour les données, `vectors`. Les identifiants des régions et des variables (*vecteurs*, comme `v_CA21_1`) sont ceux qu'utilise cancensus.

## Utiliser les données

Les données du recensement sont publiées par Statistique Canada sous la [Licence ouverte de Statistique Canada](https://www.statcan.gc.ca/fr/conditions-utilisation/licence-ouverte). Citez Statistique Canada comme source. Mentionner CensusMapper est apprécié, mais pas obligatoire. Les limites géographiques ont été traitées pour la cartographie et peuvent différer légèrement des fichiers publiés par Statistique Canada.
