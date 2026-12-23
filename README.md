# MARSS (MAR-kdown S-imple web-S-ite)

*Slogan : Pour garder vos idées sur terre*

[![lignes de code](Doc/code.svg?dummy=8484744)](Doc/code-marss.txt) [![resultats de tests](Doc/testBadge.svg?dummy=8484744)](Doc/test-report.md) [![nombre de fonctions](Doc/fonctions.svg?dummy=8484744)](Doc/marss.md) [![couverture de code par les tests](Doc/coverageBadge.svg?dummy=8484744)](Doc/coverage.md) [![convention de codage](Doc/qualityBadge.svg?dummy=8484744)](Doc/qualite-marss.txt)

Clin d'oeil à la conquête spatiale.  
Jouer à se donner de grandes ambitions, mais trop grandes, avec deux S dans le nom.  
Parce qu'il existe tant de générateurs de site statique, et que cela peut sembler si fantastique, alors que...  
Cela peut être fait en peu de lignes de code (du moins au départ), et beaucoup de dérision et de pédagogie.   

- Contenu markdown.
- Code en python.
- Exposition html d'un site statique.


## Comment installer l'application

Pré-requis :
- python sur l'environnement de travail (voire un environnement virtuel python),
- un installateur de paquet ou gestionnaire de dépendance tel que pip,
- console de commande shell (plutot de type linux, comme git bach dans windows).

Depuis la racine du projet, en ligne de commande :
```
# installer les paquets

pip install -r requirements.txt
```

## Comment utiliser l'application


1. Dans le dossier **Content**, gérer le contenu sous forme de fichiers markdown avec ```l'extension .md``` puisque c'est un site statique de transformation de markdown en html. 
1. Pour gérer des images éventuelles incluses dans vos fichiers markdown, disposer ces images/medias dans le dossier **Media** au même niveau que Content
1. Dans le dossier **Conf**, un fichier yaml permet de gérer la configuration de manière explicite.
1. Pour la version STANDARD de l'applicatif qui est non intrusive en méta données, ajouter au nom de fichier ```le préfixe en majuscule < PREF- >```qui permet de déterminer la catégorie unique d'appartenance du billet.
1. Pour la version STANDARD de l'applicatif qui est non intrusive en méta données, mettre [un chapô](https://www.href.fr/redaction-web-quest-ce-quun-chapo-et-comment-bien-le-rediger/) ou ```texte d'accroche entre le titre de niveau 1 et le titre de niveau 2 du post``` pour qu'un extrait soit automatiquement généré en page de catégorie.
1. Pour publier ou prévisualiser le contenu, ouvrir la console depuis le dossier du dépôt Git.
    ```
    # A la racine du 'repository' (et dans l'environnement virtuel ?) taper

    python Code

    # Visualiser les informations de débuggage en console
    # Le navigateur par défaut s'ouvre avec le site statique.

    # Ne fermer ou arrêter la console que pour arrêter le serveur

    CTRL + C
    ```
1. Pour publier ailleurs le site statique, dans ce premier niveau de la version STANDARD,  
l'utilisateur est libre de ses actions.
1. Pour avoir un aperçu du résultat, [consulter la démonstration en ligne](https://dev4use.github.io/)

## Comment vérifier la qualité de l'application

Pour vérifier la qualité de l'application, certains tests qualité sont lancés et les résultats sont dans [la documentation](Doc/README.md).  

- Taille du code et proportions de commentaires.
- Rapport de violation des normes de codage.
- Complexité cyclomatique (objectif de ne pas être à C et +)
- [Documentation du code source](Doc/marss.md).

Pour lancer les analyses et rapports :

```
# A la racine du repository

pdoc --config sort_identifiers=True --force --html --output-dir Doc/ Code/marss.py \
& pdoc --config sort_identifiers=True --force --output-dir=Doc/ Code/marss.py \
& flake8 --max-line-length=121 --max-doc-length=99 --format=pylint --statistics --output-file=Doc/qualite-marss.txt Code/ \
& python -m radon cc --min C --order SCORE Code/ > Doc/complexite-marss.txt \
& pygount Code/marss.py --format=json | python -m json.tool > Doc/code-marss.json \
& pygount Code/marss.py --format=summary --out=Doc/code-marss.txt \
& pygount Code/marss.py  --format=cloc-xml --out=Doc/cloc.xml 

# Etant dynamique, la couverture de code est exécutée par pytest lui même en configuration.
```

## Comment afficher la qualité de l'application

Pour information, voici comment sont générés les badges :

```
# A la racine du repository

python Tests/qualite.py \
& genbadge tests -i Doc/junit.xml -o Doc/testBadge.svg \
& genbadge coverage -i Doc/coverage.xml -o Doc/coverageBadge.svg \
& genbadge flake8 -i Doc/qualite-marss.txt -o Doc/qualityBadge.svg
```

## Comment tester l'application

L'application utilise le format de description Gherkin BDD pour les tests.  
Il est ainsi possible de voir et comprendre le comportement du système.  
Le comportement du système est retracé à travers [les features en BDD](Tests/Features/).  
Pour lancer les tests :

```
# A la racine du repository

python -m pytest Tests
```
La couverture du code par les tests (mesure quantitative à prendre avec des pincettes) est :
 - consultable par badge et [rapport markdown en doc](./Doc/coverage.md),
 - analysable dans un fichier html de rapport de test qui [les points non couverts](./Tests/Report/coverage/index.html)

## Comment maîtriser la croissance de l'application

Il y a une volonté délibérée de maîtriser la croissance, surtout d'une version standard orientée MVP.

| évol. | 20260507 | 20260512 | 20260919 | 20261213 | 20261220 | 20261221 |
|--- | --- | --- | --- | --- | --- |--- |
| [code](https://github.com/dev4use/marss/commits/main/Doc/code.svg) | 300 | 357 | 367 | 374 | 401 | 409 |
| [fonctions](https://github.com/dev4use/marss/commits/main/Doc/fonctions.svg)| 18 | 25 | ... | 25 | 26 | 27 |
| [tests](https://github.com/dev4use/marss/commits/main/Doc/testBadge.svg) | 32 | 34 | 37 | 38 | 40 | 41 |
| [VALEUR](https://dev4use.github.io/PROJET-valorisation-application.html) |  |  |  | 205 | 221 | 221 |


| évol. | 20261223 | |
|--- | --- | --- |
| [code](https://github.com/dev4use/marss/commits/main/Doc/code.svg) |  403 | |
| [fonctions](https://github.com/dev4use/marss/commits/main/Doc/fonctions.svg)|  29 | |
| [tests](https://github.com/dev4use/marss/commits/main/Doc/testBadge.svg) | 41 | |
| [VALEUR](https://dev4use.github.io/PROJET-valorisation-application.html) |  244 |  |

Pour retour d'expérience, sans volonté délibérée d'historiser, l'historique est assez difficile à reconstituer en recherchant chaque commit. Sûrement y-a-t-il moyen d'automatiser la récupération des données par script.
