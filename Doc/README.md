# Documentation de l'application Marss

Vous pouvez trouver ici plusieurs éléments :

## Documentation du code source

Les fonctions sont exposées dans l'ordre de la cinématique produit.  
Chaque fonction est commentée, et son code source est visible au besoin.  

- [marss.md](marss.md)

La [documentation html](marss.html) est également disponible


## Analyse quantitative du code source

Des indicateurs intéressants sont disponibles en brut et en relatif.  
Exemple : connaître la taille du code source, le pourcentage des commentaires...  

- [code-marss.txt](code-marss.txt) et autres formats

## Analyse qualitative du du code source

Le rapport consigne "les violations de la norme".  
Même si la norme n'est pas à respecter strictement,  
cela donne un indicateur du niveau d'écart avec des conventions de codage python.  

- [qualite-marss.txt](qualite-marss.txt)

## Documentation exécutable du système

Pour remplacer une documentation utilisateur jugée inutile pour un site intuitif,  
la documentation du système est disponible sous forme de [Feature en BDD](../Tests/Features/).

Cette documentation est exécutable en test.  
Le rapport de test est visible en markdown :  

- [test-report.md](test-report.md)

Ce rapport est également disponible [en html](../Tests/Report/report.html) dans Tests/Report/.

## Evolution quantitative de l'application

Il y a une volonté délibérée de maîtriser la croissance, surtout d'une version standard orientée MVP.

| évol. | 20260507 | 20260512 | 20260919 | 20261213 |
|--- | --- | --- | --- | --- |
| [code](https://github.com/dev4use/marss/commits/main/Doc/code.svg) | 300 | 357 | 367 | 374 |
| [fonctions](https://github.com/dev4use/marss/commits/main/Doc/fonctions.svg)| 18 | 25 | ... | 25 |
| [tests](https://github.com/dev4use/marss/commits/main/Doc/testBadge.svg) | 32 | 34 | 37 | 38 |

Pour retour d'expérience, sans volonté délibérée d'historiser, l'historique est assez difficile à reconstituer en recherchant chaque commit. Sûrement y-a-t-il moyen d'automatiser la récupération des données par script.
