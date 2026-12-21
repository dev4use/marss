
Feature: Générer le site statique
    Opérations de :
    - récupération
    - transformation
    - enrichissement
    - présentation
    - publication

    @nominal
    Scenario: récupérer la configuration interne
        Given Je Ne Précise Pas La Configuration 
        When je récupère la configuration
        Then Je Recois La Configuration par défaut

    @alternatif
    Scenario: récupérer la configuration externe
        Given Je Précise La Configuration
        When je récupère la configuration
        Then Je Recois La Configuration Personnalisée 

    @erreur
    Scenario: récupérer la configuration avec erreur de chemin
        Given j'indique une configuration inexistante
        When Je récupère la configuration inexistante
        Then Je reçois une erreur de chemin

    @erreur
    Scenario: récupérer la configuration avec erreur de format
        Given J'ai une configuration mal formatée
        When Je récupère la configuration mal formatée
        Then Je reçois une erreur de format

    @robustesse
    Scenario: logger les événements
        Given j'ai un fichier de log configuré
        When je veux logger un événement
        Then je vois apparaître l'événement en log

    @robustesse
    Scenario: récupérer le contenu
        Given Le Contenu A Des Fichiers Markdown Parmi D'autres Extensions
        When Je Récupère Les Fichiers
        Then Je Recois La Liste Des Fichiers Markdown
        Then Les Fichiers D'autres Extensions Sont Absents

    @nominal
    Scenario: récupérer les fichiers markdown présents en contenu
        Given le contenu n'a que du markdown
        When Je Récupère Les Fichiers
        Then Je Recois La Liste Des Fichiers Markdown Exclusivement

    @robustesse
    Scenario: récupérer des fichiers markdown en doublon
        Given le contenu a des fichiers au nom identique
        When Je Récupère Les Fichiers avec doublon
        Then j'ai une alerte concernant les doublons
        Then Je Recois La Liste Des doublons avec un nom incrémenté

    @nominal
    Scenario: récupérer les fichiers html, labels et catégories
        Given la liste des markdowns propre est prête
        When je demande cette liste en lien html avec catégorie
        Then je reçois une liste ordonnée par catégorie
        Then j'ai un label pour chaque lien
        Then chaque lien est vers un fichier html
        Then le fichier source md est consigné

    @robustesse
    Scenario: récupérer des fichiers html, parfois incomplets
        Given la liste des markdowns parfois sans préfixe est prête
        When je demande cette liste en lien html avec catégorie
        Then j'ai une catégorie par défaut pour une page sans préfixe

    @nominal
    Scenario: récupérer les liens de toutes les pages
        Given le référentiel complet des pages est disponible
        When je demande la liste finale des liens
        Then j'ai une liste de libellé url

    @nominal
    Scenario: transformer les liens md
        Given j'ai des contenus md avec lien md
        When je veux transformer ces liens md
        Then je me retrouve avec des liens html

    @nominal
    Scenario: transformer le chemin image
        Given j'ai des images en contenu md
        When je veux transformer ces chemins
        Then je me retrouve avec des chemins modifiés

    @nominal
    Scenario: afficher le menu du site
        Given la liste de libellé url
        When je demande le menu des pages
        Then j'ai une liste par catégorie
        Then j'ai toutes les pages dans les bonnes catégories

    Scenario: identifier les liens des posts précédent et suivant
        Given ma liste comporte <nombre> posts
        When je suis au post <index>
        Then j'ai en post precedent <precedent>
        Then j'ai en post suivant <suivant>

        @nominal
        Examples: assez de posts
        | nombre | index   | precedent | suivant |
        | 3      | milieu  | premier   | dernier |
        | 3      | dernier | milieu   | premier |
        | 3      | premier | dernier  | milieu |

        @alternatif
        Examples: pas assez de posts
        | nombre | index   | precedent | suivant |
        | 2      | milieu  |  premier  |  aucun  |
        | 2      | premier  |  aucun  |  milieu |
        | 1      | premier  |  aucun  |  aucun |

    Scenario: afficher les liens des posts précédent et suivant
        Given ma liste comporte <nombre> posts
        When j'affiche le post <index>
        Then j'ai ce résultat <affichage>

        @nominal
        Examples: sortie html nominale
        | nombre | index   | affichage |
        | 3      | milieu  | < <a href="premier.html">premier</a> \| 1920-12-01 - 0 min (150 mots) \| <a href="dernier.html">dernier</a> >|

        @alternatif
        Examples: sortie html alternative
        | nombre | index   | affichage |
        | 1      | premier  | aucun lien |

    @nominal
    Scenario: récupérer les infos du markdown
        Given mon fichier comporte 200 mots
        When je récupère les informations du fichier
        Then j'ai la date de modification du fichier
        Then j'ai le nombre de mots du fichier
        Then j'ai le temps de lecture du fichier

    @nominal
    Scenario: afficher les posts d'une catégorie
        Given ma liste comporte <nombre> posts
        When j'affiche les posts de la catégorie
        Then j'ai mes liens pour chaque post
        Then j'ai mon extrait pour chaque post

        Examples:
        |nombre|
        |3|

    @robustesse
    Scenario: gérer les cas anormaux d'extrait
        Given mon post a <type de post>
        When je génère l'extrait du post
        Then j'ai un résultat <type de résultat>

        Examples:
        |type de post| type de résultat |
        | un contenu sans h1 | vide |
        | un contenu après h1 vide | vide |
        | un contenu sans h2 | vide |
        | un contenu avec balises | sans balises |

    @nominal
    Scenario: liste des posts sans les pages de footer
        Given la liste des posts comprend des pages footer
        When je prévois de ne récupérer que les nouveautés
        Then j'attends avant traitement une liste expurgée

    @nominal
    Scenario: top 10 des actualités en nombre
        Given les fichiers markdowns avec contenu conformes sont présents
        Given le nombre d'actualité demandé ne dépasse pas le nombre de fichiers
        When je demande la liste des actualités
        Then la liste des actualités a la bonne taille
        Then la liste des actualités est bien ordonnée

    @robustesse
    Scenario: top 10 des actualités en sous nombre
        Given les fichiers markdowns avec contenu conformes sont présents
        Given le nombre d'actualité demandé dépasse le nombre de fichiers
        When je demande la liste des actualités
        Then la liste des actualités a la taille maximum disponible

    Scenario: afficher les liens du footer
        Given le préfixe footer est <presence_configuration> en configuration
        Given les pages correspondant au préfixe footer sont <presence_page>
        When je demande le menu footer
        Then j'ai le menu footer <presence_menu> en pied de page

        @nominal
        Examples: présenter les liens en footer
          | presence_configuration | presence_page | presence_menu |
          | present                |    presentes  |    present    |

        @robustesse
        Examples: ne pas présenter les liens en footer
          | presence_configuration   | presence_page | presence_menu |
          | absent                   |    absentes   |    absent     |
          | present                  |    absentes   |    absent     |

    @nominal
    Scenario: récupérer le contenu md de la page d'accueil
        Given la page d'accueil est en configuration
        When je souhaite récupérer le contenu de la page d'accueil
        Then le contenu correspond à celui du fichier indiqué en accueil

    @alternatif
    Scenario: récupérer le contenu html de la page d'accueil
        Given la page d'accueil est en configuration
        When je souhaite récupérer le contenu html de la page d'accueil
        Then j'ai le lien accueil actif

    @alternatif
    Scenario: créer le fichier html de l'accueil
        Given la page d'accueil est en configuration
        When je souhaite créer le fichier html de la page d'accueil
        Then le fichier créé s'appelle index.html

    @alternatif
    Scenario: récupérer le html d'une page avec menu page actif
        Given le menu de page est en configuration
        When je souhaite récupérer le contenu html d'une page forçant le plan de page
        Then j'ai le menu page actif    

    @nominal
    Scenario: preparer le dossier de destination
        Given le répertoire destination est connu
        Given le répertoire de destination n'est pas vide
        When on nettoie le dossier destination
        Then le dossier de destination est vide

    @nominal
    Scenario: disposer de tous les fichiers du site statique
        Given est finalisé le referentiel des pages
        Given est finalisé chaque menu
        Given est finalisé chaque contenu html
        When on nettoie le dossier destination
        When on dépose le dossier media dans le dossier
        When on dépose le dossier image dans le dossier
        When on dépose le fichier html de chaque contenu dans le dossier
        Then on a le style css du site présent dans le dossier
        Then on a le dossier image présent dans le dossier
        Then on a chaque fichier html du contenu présent dans le dossier

    @nominal
    Scenario: visualiser le site statique
        Given le site est configuré et le contenu markdown est présent
        When je lance la génération du site
        Then le site est accessible en serveur de debug
