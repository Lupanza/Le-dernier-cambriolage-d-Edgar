->debut
VAR tempsh = 0
VAR tempsminute =0
==function temps (ref h, ref min)==
{min >= 60:
    ~min -= 60
    ~h +=1
}
{h <=1:
    {22+h}h
-else:
    00h
}
{min<10 && h < 2: 
    <>0{min}
}
{min>=10 && h <2:
    <>{min}
}
{h ==2:
<>00
}
~return h
VAR lu_intro = false
===debut===
{not lu_intro :
Cela fait déjà quelque mois que je suis dans ce miteux appartement. Il me reste de moins en moins d'argents. Moi Edgar le grand cambrioleur du siècle. Les casses du bon vieux temps et leur richesse que j'ai ainsi volé n'ont pas suffi de payer ma retraite.
}
    ~lu_intro = true
*Que font mes camardes
    Je n'aurais jamais dû les faire partir ainsi. C'est moins ennuyeux avec eux. Après voilà ils voulaient encore continuer à faire des cambriolages et moi j'avais trouvé l'amour... en tous cas je le pensais avant de me ruiner. Ils doivent sûrement continuer leurs vies de casses en casses.
    -> debut
*Regarder dans le frigo
    Presque rien. À part de l'eau ou des plats instantanée moitié mangé. Faut vraiment que je fasse quelque chose.
    ->debut
*Regarder la télévision
    -> television
*Regarder le journal
    ->journal

==television==
    Heureusement que j'ai encore ma télévision. Je peux au moins mettre du bruit dans ce piteux appartement.
    "Dans les prochains jours, dans le Musée National, le riche collectionneur Midas va nous empruntez un de ces artefacts pour montrer qu'il n'y a plus de risque de vol de la part d'Edgar dans notre ville."
    C'est pas comme si je volais au pauvre ou n'importe qui ou quoi. Je vole que ceux qui ont des profils louche. Parlant de louche, ce Midas me dit quelque chose.
    *Tient voilà bien un beau pactole qui se présente à moi
->profil_de_la_victime

==journal==
*Lire article sur moi
    Voilà que je lis encore des faits divers sur moi. "Plus aucun vol rocambolesque de la part du célèbre cambrioleur Edgar depuis des lustres! A-t-il raccroché?" Pas vraiment, j'ai juste perdu toute envie de faire cela.
    **Continuer à lire
    -> article_speciale
*Lire les autres articles
    Ça se voit que ça fait longtemps que je n'ai plus fait de casses vu la banalité des articles. Peut-être c'est pour le bien de tous.
        Tiens voilà un article sur l'inspecteur qui me poursuit sans relâche.
        "La retraite anticipée de l'inspecteur tout aussi fou qu'Edgar chargé de l'enquête de ces vols!"
        Le pauvre, il doit être comme moi coincé dans son appartement lui aussi. Ou il guette chaque faits et gestes que je fais. C'est soit l'un ou l'autre.
        **Continuer à lire
        -> article_speciale
=article_speciale
    Tiens voilà ce qui peut m’intéresser!
    "Suite à la disparation des cambriolages d'Edgar, Midas, riche collectionneur décide de montrer un de ces artefacts dans le Musée National pour prouver la disparition de ce voleur!" 
    *C'est quoi cette provocation!
    ->profil_de_la_victime


==profil_de_la_victime ==
Un riche collectionneur veut montrer sa fortune dans un musée pour me ridiculiser. De plus cet homme j'ai l'impression que je le connais dans le marché noir ... Rien que pour la provocation il vaut la peine que j'arrête ma retraite anticipée juste pour cette fois.
*Comment vais-je faire?
-> prep

VAR préparation = 0
==prep==
{ préparation == 3:
   ->depart
}
*Repérage  
     Bon il faudra aller sur le terrain pour savoir où se trouve ce fameux artefact! J'ai déjà été et volé plusieurs objets dans ce musée mais vu le bon homme il va préparer quelque chose pour moi!
    ~préparation = préparation + 1
    ->prep
*Planifier la casse 
    Je n'ai plus tellement les moyens d'antan. La casse va être peu spectaculaire que les précédentes. Je me tiraille entre me déguiser en l'inspecteur ou en garde ... On verra sur le terrain. Mais un bon début serais d'envoyer ma carte de visite!
    ~préparation = préparation + 1
    ->prep
*Trouver qui est réellement le provocateur
    Il me dit quelque chose ce Midas ... Sa collection ne vient pas de sources licites. Il doit cacher des choses ce petit malandrin pour vouloir m'attaquer à moi
    ~préparation = préparation + 1
     ->prep

=depart
*Je me demande ce que l'inspecteur va faire dès qu'il sait que je suis toujours là!
->Entree_de_l_inspecteur


VAR Carte_visite = false
VAR visage_tripot = false
=== Entree_de_l_inspecteur ===
<> ENTRÉE MUSÉE
Enfin il sort de sa tanière cet Edgar! moi qui le cherche partout sans rien trouver. C'est le moment idéal de finir avec mon œuvre de tout une vie et de l'arrêter. Tant d'année à le poursuivre au 4 coins du monde. À subir ces humiliations en tous genre. Maintenant, il est sûrement dans la nécessité de faire quelque chose et de voler un artefact. Le connaissant il a plus un rond et il a besoin de liquide. Ce Midas, qui il soit, sera celui qui me permettra à l'arrêter j'en suis sur! 
*Cette fois je vais réussir
    Malgré, les tentatives du service de police de me mettre dans le placard. Je vais l'attraper avec mon simple pistolet et ma paire de menotte. J'ai fait avec moins que ça.
    Il est 22h bien après la fermeture du musée au public. Typique pour Edgar.
**Allons voir ce Midas
->entree_musee_Midas

VAR impatience = 0
VAR lu = false
= entree_musee_Midas 

{ not lu:
~temps(tempsh,tempsminute)
<> ENTRÉE MUSÉE
Midas: Tiens ne serait-ce pas l'inspecteur qui poursuit jours et nuits Edgar! Je ne vous ai pas appelé pour m'aider qu'est ce que vous faite ici.

Inspecteur: Monsieur, je suis envoyé automatiquement dans tous le cas ou Edgar serait impliqué. Donc me voilà!

M: (à voix basse) Il va m'énerver celui-là ...
}
~lu = true
{
-impatience == 1:
Midas à l'air un peu agacer de vous.
~tempsminute += 5
-impatience ==2:
Il a l'air de plus en plus récalcitrant à répondre à vos questions.
-impatience >=3:
Sans rien dire il vous fait un geste de la main vous disant de partir.
{ visage_tripot:
<> Un peu logique vu la manière dont vous êtes traité de lui.
}
~tempsminute += 5
    -> centre_musee
}

*Expliquer mon mandat
I: Vous voyez je suis mandaté par la police car je suis le se-

M: Mandaté! Encore! Vous avez plus qu'échoué que réussi en regardant votre palmarès.

I: Vous voyez d'autres ont essayé, mais personne ne l'ont arrêter à part moi.

M: Après vu l'incompétence de la police ...

I: Ça, c'est une autre histoire monsieur.
~impatience +=1
 ->entree_musee_Midas

*Expliquer mes prouesses
I: Vous voyez j'ai réussi à coffrer Edgar plus d'une centaine de fois!

M: Est donc une centaine de fois libérer.

I: C'est un maître de l'évasion!
~impatience +=1
->entree_musee_Midas

*Expliquer les risques 
I: Vous attaquez à un gros morceau monsieur. Edgar planifie des casses de grande finesse. De plus il a déjà cambriolé ce musée par le passé et ...

M: Je le sais bien mais tout homme se fatigue voyez-vous.

I: Je le sais mais ces manières sont parfois non-orthodoxe. Il a réussi à voler des objets qu'on disait impossible à voler

M: Eh bien je pense faire un miracle ce soir alors ...
~impatience +=1
->entree_musee_Midas
*Expliquer les coupes budgétaires

I: Avec tout le temps qui s'est passé entre maintenant et le dernier cambriolage d'Edgar, le budget a été réduit grandement. Cependant, j'ai réussi à l'attraper avec moins que ça!

M: Pourquoi vous m'expliquer les coupes. Je n'avais pas besoin de vous pour me rendre compte du manque de personnel!

I: Désolé...
~impatience +=1
->entree_musee_Midas
*Demander la carte de visite 
M: La voici:
"Bien le bonjour, Monsieur le collectionneur!

Me voilà en vacances que vous me provoquez d'une manière des moins honorable. L'artefact que vous montrez ne mérite pas d'être dans votre ridicule collection ou dans le Musée National mais bien dans l'Edgar Museum! Je viendrais donc vous clouez le bec quand les cloches sonneront 12 fois en prenant votre précieux artefact tous en vous montrant le vrai visage que vous avez!

À plus!
Edgar"

M: Pathétique, il continue à faire le même coups encor et encor. Il continue de faire ces cartes à la noix.

I: Ne baissez pas vos gardes il compte sûrement sur ça pour vous voler!
~Carte_visite = true
~impatience +=1
->entree_musee_Midas
*Agripper son visage et enlever son masque 

M: QU'EST CE QUE VOUS FAITES!

I: Vous voyez Edgar peut se camoufler en n'importe qui donc il faut que je vérifie-

M: ARRÊTEZ TOUT DE SUITE!

I: je vois que vous n'êtes pas lui. Mais je vous assure ... Je l'ai arrêté plusieurs fois comme ça!

~impatience += 10
~visage_tripot = true
->entree_musee_Midas

VAR lu2 = false

VAR indice_artefact = false
VAR indice_nbr_camera = false
VAR indice_passe_Midas = false

VAR presence_EDGAR = false
VAR parler_garde_salle_secu = false
VAR EDGAR_parmi_nous = false
==centre_musee==

~temps(tempsh,tempsminute)
<> CENTRE MUSÈE
{tempsh ==2:
->fin_enquete_force
}

{-not lu2:
Il n'est pas très commode ce collectionneur. Il faut que j'inspecte ce musée pour avoir le plus de chance d'attraper cet Edgar.
{Carte_visite:
D'après la carte de visite j'ai 2 heures pour trouver des indices avant sa casse.
-else:
D'après mon expérience il va faire la casse à minuit. C'est plus fort que lui.
}
~lu2 = true
<> Le connaissant, il est sûrement déjà là.
}

+Aller dans la salle de sécurité
~tempsminute +=5
->securite
+Aller dans la salle de l'artefact
~tempsminute +=5
->artefact
+Balader dans les couloirs
~tempsminute +=5
->couloir

VAR lu3 = false
VAR supposition_securite = false
==artefact
{tempsh ==2:
->fin_enquete_artefact
}
~temps(tempsh,tempsminute)
<> SALLE DE L'ARTEFACT
{not lu3:
Vous regardez l'endroit où se trouve le fameux artéfact. Il se trouve au centre du musée dans une pièce carré au haut plafond. Il est aussi placé sur un piédestal joliment décoré.
~lu3 = true
}
+Le regarder
    Vous ne voyez pas pourquoi ce qu'il y a grand-chose de spéciale à se bout de cailloux sculpter d'une culture ancienne dont vous ne saviez pas le nom.
    {Carte_visite:
        Mais plus vous regarder de plus près, vous aviez un souvenir d'artefact volé qui ressemble à celui-là. Peut-être une raison que le collectionneur soit si agressif à votre égard.
        ~indice_artefact = true
    }
    <> Vous regardez longuement cet artefact pour essayer de calculer sa valeur en vain.
    ~tempsminute += 15
    ->artefact
*Regarder la sécurité
    Vous regardez si Midas a prévu de mettre un piège autour de l'artéfact. Vous remarquez un fil presque imperceptible autour accrocher à l'objet. Pas très original vous pensez. Manque plus que ce fil active une trappe et on aurait tous vu...
    ~tempsminute += 10
    ~supposition_securite = true
    ->artefact
*Regarder le plafond
Vous regardez ce qu'il y a au-dessus de l'artefact et vous voyez un grand plafond vitré. Quand vous réfléchissez à ce toit vous pensez aux nombreuses fois où Edgar s'est enfui en brisant les verres d'un plafond similaire.
~tempsminute += 10
-> artefact
+Revenir en arrière
->centre_musee

VAR info_Midas = false

VAR lu_gard_spe = false
VAR demasque = false
==couloir==
{tempsh ==2:
->fin_enquete_force
}
~temps(tempsh,tempsminute)
<> COULOIR
Vous déambulez dans les couloirs du musée. Vous voyez d'autre exposition que le bâtiment offre. Vous voyez aussi un garde dans les couloirs. Bien évidemment, il y aussi des toilettes.

+Parler au garde
{tempsh <1:
->discussion_garde_couloir
-else:
->discussion_garde_couloir_spe
}
+Regarder les autres objets
Vous vous demandez pourquoi voler ce qu'il semble être un bout de caillou alors que le musée regorge de trésor en tous genre. Vous semblez être médusez par ses œuvres que vous n'avez pas vu le temps passé.
~tempsminute += 10
->couloir
+Aller aux toilettes
~tempsminute +=5
->toilette
+Revenir en arrière
->centre_musee

VAR Deja_parler_garde_info = false
VAR Deja_parler_garde = false
VAR Boucle_discussion_garde = 0
VAR Boucle_discussion_garde_spe = 0

VAR Repetition_discussion_garde = 0
=discussion_garde_couloir
~temps(tempsh,tempsminute)
{
-tempsh <1:
*Comment ça va!

G 1: Bien. J'ai juste hâte de rentrer après la tournée de 23h pour rentrer chez moi.

I: Restez tout de même à l'affût. Edgar peut déjà jouer des tours.
~tempsminute +=5
-> discussion_garde_couloir

+Avez-vous des informations?
{Deja_parler_garde_info && Boucle_discussion_garde ==0:
G 1: Je n'ai pas d'autres infos pour vous. Juste à regarder ma montre pour savoir quand je peux partir.

I: Restez sur vos garde!
}
{not Deja_parler_garde_info && Boucle_discussion_garde ==0:

G 1: Non pas vraiment. Je n'ai rien vu d'inhabituel ici dans ce musée... De plus il y a peu de garde pour la sécurité d'un artefact sensé être important.

I: À cause de mes échecs, le budget de sécurité c'est amoindri à cause de mes échecs et qu'Edgar se montre plus. Mais ce n'est pas une raison d'être moins attentif.
}
{Boucle_discussion_garde ==1:
Le garde fait mine de ne pas vous regarder. À la place, il regarde sa montre avec une grande concentration.
~Repetition_discussion_garde +=1
}
{Boucle_discussion_garde == 2:
Le garde sort un journal qu'il avait dans sa poche.

G 1: Euh non ... pas plus qu'avant.

Il commence à le lire et essaye de vous ignorer. Au moins vous ne sentez pas aussi vieux sachant que d'autres personnes lisent le journal.
~Repetition_discussion_garde +=1
}
{Boucle_discussion_garde ==3:

G 1: Toujours pas ...

Il commence à marcher un peu de droite à gauche pour passer le temps.
~Repetition_discussion_garde +=1
}
{Boucle_discussion_garde ==4:
Le garde sort un téléphone de sa poche

G 1: Hein?

Il est obnubilé par cet appareil. Quand vous regardez ce qu'il fait vous voyez un petit serpent se déplacer sur l'écran.
~Repetition_discussion_garde +=1
}

{Boucle_discussion_garde == 5:

Le garde soupire à votre question.

G 1: PFFFFFFFFFF... Non!
~Repetition_discussion_garde +=1
}

{Boucle_discussion_garde == 6:

Le garde tourne les yeux sans dire un mot.
~Repetition_discussion_garde +=1
}

{Repetition_discussion_garde == 6:
Vous voyez le garde devenir agacé par vos questions.

G 1: Bon sang! Vous n'avez pas quelqu'un d'autre à qui vous pouvez parler!

Ces mots vous blessent un peu.
}
~Boucle_discussion_garde = RANDOM(1,6)
~Deja_parler_garde_info = true
~tempsminute+= 5
->discussion_garde_couloir

*Rester sur vos garde!
G 1: Vu le temps que cet Edgar n'a plus cambrioler, je pense que si je suis un peu moins concentré ne va pas nous empêcher de l'arrêter.

I: Ça se voit que vous ne le connaissez pas celui. C'est un génie du déguisement, de l'évasion et un coureur de jupon. Ne pas se méfier de lui est une erreur fatidique. Ces exploits sont même admirable du fait ...

G 1: Excusez-moi, mais est-ce que vous êtes avec nous ou vous êtes dans son fan club?

I: Heu... Non heyhey! Pardonnez-moi...

~tempsminute += 5
->discussion_garde_couloir
+Dire au revoir

G 1: Au revoir 
~Deja_parler_garde = true
~tempsminute +=5
->couloir
-tempsh == 1:
G 1: Excusez-moi, mais mon travail est fini. Je vous laisse avec l'autre garde.

Vous le voyez partir au loin avec un air joyeux et serre la main de son remplaçant. Le nouveau garde se rapproche de vous en souriant.

G 2: Bonjour!
~Deja_parler_garde = true
->discussion_garde_couloir_spe
}

VAR Deja_parler_garde_spe = false
VAR Deja_parler_garde_spe_info = false
VAR Repetition_discussion_garde_spe = 0
=discussion_garde_couloir_spe

~temps(tempsh,tempsminute)
{not lu_gard_spe && EDGAR_parmi_nous:
    Quand vous voyez le garde, vous reconnaissez son uniforme. Il a certain détail qui ressemble celui du garde que vous aviez vu de la salle de sécurité.
    ~lu_gard_spe = true
}
{tempsh ==2:
I: Désolé faut que je vous laisse! C'est l'heure où Edgar va faire son cambriolage.

G 2: Tchao Et bonne chance!
->fin_enquete_force
}
~Deja_parler_garde_spe = true
{EDGAR_parmi_nous:
*Avez-vous vu des gardes suspect?

G 2: Non je n'ai rien vu de telle pourquoi?

I: le garde de la salle de sécurité à disparu et vu qu'Edgar est un maître du déguisement, il pourrait utiliser son costume pour se cacher parmi nous.

G 2: En tous cas rien d'inhabituel.
~tempsminute+=5
-> discussion_garde_couloir_spe
}
{demasque:
* Puis-je voir vos papiers de garde?

G 2: Oui le voici pourquoi?

Vous lisez les papiers et vous remarquez que ce sont des papiers aux normes... Pourtant vous dans la certitude que c'est sûrement lui
~tempsminute +=5
->discussion_garde_couloir_spe

* Enlever son masque 

I: HAHA te voilà Edgar.

E: Inspecteur! Je savais que tu me démasquerais ainsi! T'as pas changé depuis!

I: Ne t'inquiète pas je n'ai pas perdu mes techniques depuis la dernière fois!
->fin_spe
}

{info_Midas:
*Vous avez d'autre infos sur Midas?

G 2: Apparemment il aurait d'autre artefacts chez lui d'une immense valeur chez lui. C'est comme s'il avait un empire derrière lui.

I: Si ce qu vous dites est vrai, je dois aussi enquêter sur ce Midas alors plus en profondeur

~indice_passe_Midas = true
~tempsminute += 5
->discussion_garde_couloir_spe
}

{EDGAR_parmi_nous && indice_passe_Midas:
*C'est quand même étrange votre obsession sur Midas et que vous ne sachiez pas ce qui se passe en salle de sécurité.

G 2: Qu'est-ce que vous dite par là?

I:(Dans sa tête) Il est louche ce garde. Il a le même uniforme que celui dans la salle de sécurité... C'est sûrement Edgar.

~demasque = true
-> discussion_garde_couloir_spe
}

+Avez-vous des informations?
{Boucle_discussion_garde_spe == 0:
G 2: Sur Edgar non. J'ai rien trouvé mais je commence à m'inquiéter sur Midas il m'a l'air louche...

I: Comment ça?

G 2: Apparemment il est empêtrer dans des affaires de vols d'objets de valeurs comme l'artefact qu'il expose.

I: Comment vous le savez?

G 2: J'ai vu ça à la télé.

~info_Midas = true
}
{Boucle_discussion_garde==1:
G 2: Nan. Je n'ai rien vu ni entendu quelque chose de la part d'Edgar pour l'instant!

I: On ne sait jamais vous voyez.

~Repetition_discussion_garde_spe +=1
}
{Boucle_discussion_garde_spe == 2:

G 2: Toujours rien mon Inspecteur!
~Repetition_discussion_garde_spe +=1

}
{Boucle_discussion_garde_spe == 3:

G 2: J'ai beau être à l'afflux mais je ne trouve toujours pas cet Edgar ça se voit que vous êtes le seul à l'arrêter.
~Repetition_discussion_garde_spe +=1
}

{Boucle_discussion_garde_spe == 4:

G 2: Je n'ai rien vu mon cher Inspecteur.
~Repetition_discussion_garde_spe +=1
}

{Boucle_discussion_garde_spe == 5:
Le garde regarde tous les recoins du couloir. Il n'a pas fait attention à votre question.
~Repetition_discussion_garde_spe +=1
}

{Boucle_discussion_garde_spe==6:

G 2: Malheureusement non mon Inspecteur, je cherche dans tous les recoins cet Edgar. Il peut se camoufler en n'importe qui?

I: Oui! Il a pour habitude de se déguiser souvent en moi même pour duper tout le monde. Mais je ne pense pas qui le fera dans ce cas-là vu l'attitude de Midas.
~Repetition_discussion_garde_spe +=1
}
{Repetition_discussion_garde_spe == 6:

Après sa réponse, le garde vous sourit et vous dit.

G 2: Je vois que vous voulez me parlez. Je pense que vous devez partir dans d'autre recoins du musée pour trouver des indices sur Edgar. Mais cette discussion me fait plaisir! On pourrait boire un verre dans un bar après qu'on ait arrêter Edgar!

I: Oui bien sur!

Cette invitation vous remplit de joie. Cela fait longtemps que vous n'êtes plus aller avec quelqu'un boire en verre.
}
~tempsminute += 5
~Boucle_discussion_garde_spe = RANDOM(1,6)
~Deja_parler_garde_spe_info = true
->discussion_garde_couloir_spe

*Salut! Comment ça va?

G 2: Très bien mon très cher Inspecteur! j'espère qu'on arrêtera cet Edgar.

I: Bien dit mon gars.
~tempsminute += 5
->discussion_garde_couloir_spe

+Dire au revoir

G 2: Tchao Monsieur Inspecteur!

I: Au revoir mon bon gars!
->couloir

VAR Premiere_foix_toilette = false
VAR Deja_vu_plaque_toilette = false
VAR Boire = false
VAR Laver = false

==toilette==
~temps(tempsh,tempsminute)
<> TOILETTE
{tempsh ==2:
I: Mon dieu j'ai pas vu le temps passer.
->fin_enquete_force
}
{not Premiere_foix_toilette:
Vous entrez dans les toilettes pour voir s'il y a des traces d'Edgar. Vous êtes entré dans les toilettes. Vous ne le voyez pas ici donc rien à signaler.

}
{Premiere_foix_toilette:
Vous rerentrez dans les toilettes mais vous ne voyez pas de traces d'Edgar.
}
~Premiere_foix_toilette = true
->activite_toilette

=activite_toilette

{tempsh ==2:
I: Mon dieu j'ai pas vu le temps passer.
->fin_enquete_force
}
+ Vous rafraîchir
~tempsminute+=5
    {(tempsh ==1 or tempsminute >= 55)&& not Deja_vu_plaque_toilette:
    ~Boire = true
        ->toilette_plaque
    -else:
    Vous buvez abondamment de l'eau comme si vous n'aviez plus bu depuis des jours.
    I: Ahhh, c'est vrai que la bière ne rafraîchit pas autant.
    
    Quand vous levez la tête vous remarquez votre visage dans le miroir.
    
    I: Et ça fait vieillir aussi.
        -> activite_toilette
    }
+ Vous laver
~tempsminute += 5
    Vous décidez de faire une petite pause et de vous lavez les mains et votre visage. 
    {(tempsh ==1 or tempsminute >= 55)&& not Deja_vu_plaque_toilette:
    ~Laver = true
        ->toilette_plaque
    -else:
    Quand vous regardez dans le miroir vous êtes frappez par la fatigue que les traits de vote visage montre.
    
    I: Bon sang je suis si désespéré que ça...
    
    Le temps a été rude pour vous...
    ->activite_toilette
    }
+Revenir dans les couloirs
->couloir

= toilette_plaque
{Boire:
Vous buviez de l'eau comme si vous étiez dans le désert pendant plusieurs jours.
}
{Laver:
Vous vous lavez les mains et vous vous lavez le visage d'eau fraîche.
}
<> Cependant, quand vous regardez le miroir, vous remarquez d'abords votre visage vieillissant, mais surtout vous voyez qu'un des plaques de l'aération n'est plus sur l'une des cabines de toilettes.
*Inspecter la plaque
    Vous fracassez la porte de la cabine pour inspecter la bouche d'aération. Heureusement, il y'avait personne (se serait gênant sinon).
    Il y a bien une plaque par terre mais aucune trace d'Edgar.
    
    I: Ce petit gredin! Il est sûrement dans les conduits d'aération du musée en train de m'observer.
 **Revenir dans les couloirs
 ~Deja_vu_plaque_toilette = true

 -> couloir
 
 
VAR premier_fois =false
VAR deja_vu_heure_secu = false
==securite==
~temps(tempsh,tempsminute)
{tempsh ==2:
->fin_enquete_force
}
{
-tempsh == 1 && tempsminute == 0:
Avant d'entrer dans la salle de sécurité, vous entendez des bruits. Vous avez l'impression comme si une plaque est tombée et comme s'il y a eu un combat.
~deja_vu_heure_secu = true
+Entrer 
->dans_la_salle_de_securite_mod
+Revenir en arrière
->centre_musee
-tempsh <1:
->dans_la_salle_de_securite
-else:
->dans_la_salle_de_securite_mod
}

VAR lu4 = false
=dans_la_salle_de_securite_mod

<> SALLE DE SÉCURITÉ
{not lu4:
En entrant dans la salle de sécurité vous voyez une plaque d'aération au sol et personne dans la pièce.
~lu4 = true
}
{tempsh ==2:
I: Bon sang! le temps passe vite!
->fin_enquete_force
}
{parler_garde_salle_secu:
*Chercher le garde

Vous regardez de fond en comble le garde avec lequel vous avez parlez plutôt mais vous ne le retrouvez plus. Edgar l'a sûrement séquestré quelque part ...

I: Il faut que je sois vigilant. Edgar peut être parmi nous ...
~EDGAR_parmi_nous = true
~tempsminute += 5
->dans_la_salle_de_securite_mod
}
*Regarder en haut
Vous voyez un trou ou devrait être la plaque d'aération.

I: Bon sang Edgar est passé par là.
~ presence_EDGAR = true
~tempsminute += 5
->dans_la_salle_de_securite_mod
*Regarder les ordinateurs

Vous regardez les ordinateurs n'ont rien de cassez où changer. Après quelque temps d'observation, rien n'a l'air d'anormale.
~tempsminute += 5
->dans_la_salle_de_securite_mod

+Revenir
-> centre_musee

VAR Premiere_foix_salle_securite = false
=dans_la_salle_de_securite
{not deja_vu_heure_secu:
~temps(tempsh,tempsminute)
}
~deja_vu_heure_secu = false
<> SALLE DE SÉCURITÉ
{tempsh ==2:
I: Bon. J'ai assez regardé les ordinateurs. Il faut que j'aille à la salle de l'artefact.
->fin_enquete_force
}
{not Premiere_foix_salle_securite:
Vous entrez dans la salle de sécurité. C'est une salle assez petite. Vous remarquez un garde en train de regarder fixement les ordinateurs. Vous remarquez aussi une bouche d'aération assez visible en hauteur proche du plafond.
~Premiere_foix_salle_securite = true
}
*parler au garde
->discussion_garde_securite
+ regarder les ordinateurs
Vous regardez les ordinateurs et leurs écrans. Vous ne voyez rien d'anormale dans les écrans. Ce qui vous dérange un peu c'est le nombre de ces derniers.
~tempsminute += 10
->dans_la_salle_de_securite

+Revenir en arrière
{tempsh == 1:
->sortie_action
-else:
-> centre_musee
}

= sortie_action
Quand vous sortez de la pièce vous entendez des bruits. Comme si une plaque qui tombe et vous entendez des bruits d'affrontements.
    *Revenir au plus vite dans la salle de sécurité
    -> dans_la_salle_de_securite_mod
    * Ce n'est juste que le vent
    ->centre_musee
    
VAR deja_parle = false
= discussion_garde_securite
~temps(tempsh,tempsminute)
~parler_garde_salle_secu = true
{tempsh < 1 && tempsminute <= 55 && not deja_parle:
*Comment ça va!
G: Moyennement, j'ai du travail à faire. Midas veut que toutes les caméras soient bien en marche dans la salle de l'artefact.

I: Pourquoi il veut que ces caméras marchent à ce point-là pour l'artefact?

G: Midas veut que son exploit de capturer Edgar soit immortalisé le plus possible.

I: Étrange... Il veut vraiment aussi arrêter cet Edgar!
~indice_nbr_camera = true
~tempsminute += 5
->discussion_garde_securite
+Vous avez des infos sur ce qui se passe?

G: Pas vraiment mais en tous cas Edgar ne peut pas trop voler cet artefact avec moi au contrôle des caméras. Vu leurs nombres et vu ma volonté d'arrêter cet Edgar.

I: J'apprécie votre volonté! Si seulement il y'avait d'autre comme vous par le passé.
~tempsminute += 5
->discussion_garde_securite
+ Dire au revoir

G: Ne vous inquiétez pas avec moi on va attraper cet Edgar.

I: Merci, mon gars!
->dans_la_salle_de_securite
-else:
G: Bon je dois vraiment travailler sur ces caméras. Je dois vous laisser.

I: Okay je te laisse dans vos affaires.
~tempsminute += 5
~deja_parle = true
-> dans_la_salle_de_securite
}
==fin_enquete_force
{Carte_visite:
C'est l'heure de la casse d'après l'invitation. Il faut que je me retourner à la salle d'exposition.
-else:
C'est l'heure de la casse d'après votre expérience de poursuivre Edgar autant d'années.
}
->fin

VAR Dans_salle_artefect = false
==fin_enquete_artefact
~Dans_salle_artefect = true
Il est minuit et vous vous trouver dans la salle de l'artéfact. Cependant, quelque chose de surprenant se passe. Midas et un garde rentrent dans la salle d'exposition!

I: Qu'est-ce que vous faites là?

M: Je vous retourne la question. Vous! Qu'est-ce que vous faites là? J'ai la situation bien en main! J'ai même apporté un garde avec moi au cas où.

Le garde en question a une liasse de billet qui sort d'une de ses poches.
{Deja_parler_garde_spe:
<> En le voyant, vous reconnaissez le garde que vous avez parlé plutôt dans les couloirs. Vous sentez un peu déçu que le garde le plus enthousiaste à la capture d'Edgar soit tombé dans la corruption. 
}
{deja_parle && not Deja_parler_garde_spe:
<> De plus, vous remarquez qu'il a le même uniforme que celui de la salle de sécurité.
}

*Rester dans la salle
    M: Je vous implore de quitter cette salle! Edgar devrait être autre part dans le musée qu'ici.
    
    Midas commence à vous menacer et vous voyez sa main droite dans sa veste comme s'il voulait dégainer une arme.
    **Contester Midas
    ->fin_rester_dans_salle
    **Pas faire plus d'embrouille et quitter la salle de l'artéfact
    ->fin
+ Quitter la salle de l'artéfact
->fin
=fin_rester_dans_salle
I: Midas je sais ce que vous allez sortir mais vous ne pensez pas que c'est un peu extrême?

M: Toute cette opération était que j'arrête cet Edgar et que je me venge de l'humiliation qu'il m'a faite durant toutes ces années! VOUS! restez ici risque de contrecarrer mes plans et de me provoquer quelque désagrément plus tard! 

G 2: Cela est à voir mon ami Midas.

*Qu'est ce qui se passe ici!
->fin_engluer

=fin_engluer
Le garde lance une sorte de grenade que, quand il explose, une substance gluante en sort. Aspergeant vous et Midas tout en vous immobilisant.

Edgar enlève alors son déguisement de garde.

E: Alors je ne pensais pas vous voir vous deux ici en même temps. C'est un peu romantique.

I & M: EDGAR!

*Essayer ... à tout prix de ... l'arrêter!
->Edgar_envoler

=Edgar_envoler
Vous essayez de tous vos forces de vous échapper mais impossible. Vous ne pouvez qu'observez la scène.

E: Alors c'est donc ça l'artefact que vous exposez ... Ce n'est pas la meilleure que vous avez volez Midas.

Edgar fait sortir une sorte de pince pour décrocher l'artéfact au loin. Il réussit et avec ça évite le piège qui n'est qu'une trappe qui s'ouvrait en dessous.
{supposition_securite:
<> Peu d'imagination ce Midas.
}

Dans son dos un appareil à hélice sort de sa veste et il s'envole en brisant le toit vitré. Tout en vous criant:

E: TCHAO INSPECTEUR! J'ESPÈRE QUE VOUS ADOREREZ MON CADEAUX

I: EDGAR!
#CLASS: end
Edgar vous a encore humiliez une fois de plus. Pour Midas vous savez qu'une fois sorti de cette substance vous allez l'arrêter. Mais pour l'instant vous ressentez une joie que votre travail n'est pas encore fini.
->END
==fin==
{Dans_salle_artefect:
<> Vous sortez de la salle avec un peu de réticence. Vous entendez du bruit en dehors du musée.

* Aller voir ce qu'il se passe à l'extérieur
->ext
* Rerentrer dans la salle d'exposition
->salle_artefact
-else:
<> Vous vous dirigez vers la salle d'exposition mais vous entendez du bruit à l'extérieur.

* Aller voir ce qu'il se passe à l'extérieur
->ext
* Aller voir tous de même la salle d'exposition
->salle_artefact
}
=ext
Vous courrez à l'extérieur et vous voyez une silhouette qui semble être celui d'Edgar sur le bâtiment de 10 étages en face du musée.
*Foncer à sa poursuite!
-> sur_le_toit

=sur_le_toit
Vous courrez à toute allure vers ledit bâtiment pour attraper ce foutu Edgar. Vous voyez plusieurs manières de l'atteindre. Vous pouvez prendre l'escalier de secours à l'extérieure du bâtiment qui vous permet de garder un œil du musée mais est plus risquer et plus long. Ou vous pouvez entrer dans le bâtiment et prendre l'escalier pour monter au toit qui est plus rapide et sans danger mais vous ne verrez pas ce qui se passe au musée.
*Escalier interne
-> escalier_intern
*Escalier externe
->escalier_extern

=escalier_intern
Vous décidé de monter à toute vitesse l'escalier de l'intérieur de ce dit bâtiment. Après un certain temps vous réussissez à attendre les dernière marches de l'escalier.
->mauvaise_fin

=mauvaise_fin
Au toit vous voyez enfin de plus près la silhouette d'Edgar. Cependant, vous remarquez qu'il s'agissait d'un pantin ayant comme forme Edgar et qu'il est illuminé par une lampe pour crée la silhouette. Vous ressentez une fois de plus l'humiliation qu'Edgar vous a fait durant toute ces années
En larme de pars cette découverte vous regardez le musée et vous voyez l'homme que vous voulez attraper s'échapper avec l'artefact en volant dans une sorte de jet pack à hélice?
#CLASS: end
En regardant Edgar s'enfuir sous vos yeux vous vous disiez que vous n'êtes plus à la retraite
->END

=escalier_extern
Vous montez l'escalier externe mais d'autres bruits, comme une explosion, se produisent vers le musée
*continuer de monter les escaliers
->mauvaise_fin
*Revenir au musée
->fin_mitige

=fin_mitige
Vous retournez alors dans le musée et ainsi dans la salle d'exposition. En arrivant dans ladite salle vous voyez Edgar s'enfuir par le toit vitré avec un objet volant de sa confection que vous pensez irréalisable physiquement.
Edgar, dans le ciel à travers un trou dans le toit vitré, lâche:

E: TCHAO INSPECTEUR! J'ESPÈRE QUE TU VAS ACCEPTER MON CADEAUX POUR SIGNER MON RETOUR!

Avant de partir définitivement.

En effet il y a un cadeau. Midas est engluez dans une substance étrange et collante. De plus, Vous voyez aussi un trou au milieu de la pièce là ou est censé être l'artefact.
{supposition_securite:
<> Au moins vous avez vu juste sur la sécurité et du manque de considération sur Edgar de la part de Midas.
}

*Relâcher Midas
    En voyant ce qui s'est passé vous libérer le collectionneur.
    
    I: Midas je vous jure de récupérer votre artefact!
    
    M: Vu comment vous n'avez pas empêcher Edgar à le voler, je ne pense pas que je le reverrai un jour...
 #CLASS:end   
    Même en le sauvant vous n'aviez pas le moindre respect. Vous subissez une fois de plus l'humiliation d'Edgar.
    ->END
{info_Midas && indice_passe_Midas :
*Arrêter Midas
    Vous le sortez de la substance, mais, une fois sorti vous l'arrêter en même temps.
    
    M: Qu'est-ce que vous faites!
    
    I: Edgar ne vole pas n'importe qui. Certes il vole des personnes riches qui n'ont aucun scrupule mais il vole aussi des voleurs et j'ai des doutes sur la manière dont vous avez procuré vos artefacts.
    
    M: Ce ne sont que des racontars.
    
    I: On verra ça devant la justice.
#CLASS: end    
    Même si Edgar vous a humiliez encore une fois, il vous a quand même laissez faire justice une fois de plus. Montrant que votre travaille n'est pas fini.
    ->END
}
=salle_artefact
Vous entrez dans la salle d'exposition. Vous voyez Midas dans la salle et Edgar dans une confrontation.
*Tenter d'arréter Edgar
->confrontation_Edgar
*Tenter de savoir ce qu'il se passe
->discussion_finale

=discussion_finale
I: Qu'est ce qui se passe ici pourquoi vous êtes là Midas?

E: Facile, Midas voulait m'arrêter à lui tout seul pour m'humilier et montrer qui est le plus fort des voleurs!

M: Baliverne ne croyez pas à ce qu'il dit!

Bien que votre mission était d'arrêter Edgar, les derniers mots de ce dernier vous fait douter sur la culpabilité de Midas.
    *Qu'est-ce qu'Edgar veut bien dire par là?
        Vous aviez à peine pensé à ça qu'Edgar vous lance à vous et à Midas une grenade.
        
        E: Reflex!
            ->Edgar_envoler2
=Edgar_envoler2
La grenade, en explosant jette une substance indolore mais extrêmement collante. Vous voilà clouer au sol dans une concoction qu'Edgar à crée.

E: Je vous prends ça!

Edgar fait sortir une sorte de pince pour décrocher l'artéfact au loin. Il réussit et avec ça évite le piège qui n'est qu'une trappe qui s'ouvrait en dessous.
{supposition_securite:
<> Peu d'imagination se Midas.
}
E: Je vous laisse Inspecteur!

Dans son dos, un appareil à hélice sort de sa veste et il s'envole en brisant le toit vitré. Tout en vous criant:

E: TCHAO INSPECTEUR! J'ESPÈRE QUE VOUS ADOREREZ MON CADEAUX!

I: EDGAR!

Edgar vous a encor humiliez une fois de plus.
{indice_passe_Midas:
Après les dernières paroles d'Edgar, vous savez que ,quand vous sortez de cette substance, vous allez arrêtez ce Midas.
}
#CLASS: end
Cependant, vous ressentez une joie que votre travail n'est pas encore fini.
->END
VAR 2arrest = false
=confrontation_Edgar
Sans réfléchir vous sortez votre pistolet et tirez sur l'épaule d'Edgar. Votre rapidité de tir et la confusion ambiante a fait que votre tir a attends sa cible.

E: Eh bien inspecteur tu n'es pas rouillé au pistolet! T'es comme à l'époque!

Avec quelque gémissement Edgar est maintenant immobilisé.
*Arrêter Edgar
    -> arrestation_Edgar
{info_Midas && indice_passe_Midas:
*Arrêter Midas et Edgar
    ~2arrest = true
    -> arrestation_Edgar
}
=arrestation_Edgar
Voilà enfin votre œuvre de votre vie enfin réaliser! Peut-être? Vous savez que ce voleur s'est échappé à toutes prisons. Il va sûrement s'échapper en tous cas c'est ce que vous pensez en fond de vous. Que cette histoire ne finisse pas.
{2arrest:
Vous arrêtez par ailleurs Midas pour enquêter plus sur son passé. Plus vous y pensez plus vous voyez des liens avec de précédents voles d'artefacts qui ressemble à celui qui est exposé.

I: Monsieur je vous arrête pour vole d'artefacts précieux!

M: Qu'est-ce que vous faites!

E: Eh bien, voilà ce qui arrive à ce qui s'attaque au grand Edgar!

M: Taisez-vous! Vous êtes aussi arrêtez autant comme moi!

E: Moi, ça va! Je peux m'évader quand je veux!

#CLASS: end
Cette remarque vous énerve un peu. En effet, il s'est évadé de toutes les prisons il a demeuré. Cependant, le bonheur d'arrêter ces deux personnes vous fait oublier cette pensée et vous profitez de ce moment de gloire.
-> END
-else:
Cependant, vous pensez que quelque chose cloche. Comme si quelque chose manquait ou que vous n'aviez pas fait. Vous le remarquez surtout avec le regard d'Edgar qui a l'air d'être déçu de vous. 
#CLASS: end
Peu d'importance vous avez arrêté Edgar c'était votre but et puis c'est tout.
-> END
}

==fin_spe==
Vous avez démasqué Edgar avant qu'il puisse faire sa casse. C'est le moment d'en finir!
*Sortir votre pistolet et immobiliser Edgard
->Edgar_immobilise
*Sortir vos menottes et tenter d'immobiliser Edgar
->Edgar_menotte

=Edgar_menotte
Vous sortez vos menottes est vous réussissez par attraper sa main et le menottez! Vous voyez enfin votre victoire proche! Cependant, par un tour de passe passe, il réussit à s'en défaire et part en courant vers une fenêtre! À vous demander l'utilité de ces dernières...
*Le poursuivre en courant
->fin_Edagar_senfuit

=Edgar_immobilise
Vous sortez votre pistolet et essayez de visez ces jambes. Cependant, il réussit à éviter avec tout aise toutes vos balles. Il se dirige tout en esquivant vers la fenêtre. Ce qui vous montre que vos talents de tireurs vous laisse à désirer.
*Le poursuivre en courant
-> fin_Edagar_senfuit

=fin_Edagar_senfuit
Edgar saute dans la fenêtre en la brisant. En dessous se trouve son véhicule fétiche et démarre en trombe. Vous alertez les autres gardes de sa venue et ordonnez la poursuite d'Edgar. Mais la réaction est bien trop lente et quand les voitures de police démarre Edgar est bien trop loin pour le rattrapper.

Cette défaite vous laisse dans une fin douce amer. Vous avez raté de l'arrêter, mais vous avez réussi à le démasqué avant le cambriolage et vous avez espoir de le revoir ces prochains jours pour revenir et voler l'artefact.

#CLASS: end
Cet espoir vous donne une grande joie. La joie que votre travail n'est pas fini.
-> END