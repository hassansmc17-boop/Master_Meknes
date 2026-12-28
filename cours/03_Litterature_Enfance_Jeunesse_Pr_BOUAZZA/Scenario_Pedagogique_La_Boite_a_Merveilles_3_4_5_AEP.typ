// Scénario Pédagogique & Analyse Interprétative — La Boîte à Merveilles (Extrait)
// Master M-PINEP (ENS Meknès) — Littérature d'Enfance et de Jeunesse (Pr. M. BOUAZZA)
// Travail de groupe — 6 pages (conforme au modèle de la séance pratique)

#set document(
  title: "Scénario Pédagogique : La Boîte à Merveilles (3e, 4e, 5e AEP)",
  author: "Master M-PINEP - ENS Meknès",
)

#set page(
  paper: "a4",
  margin: (top: 1.6cm, bottom: 1.6cm, left: 1.65cm, right: 1.65cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.2pt, fill: rgb("#475569"))
      #grid(
        columns: (1fr, 1fr),
        align(left)[Master M-PINEP — Didactique de la Littérature de Jeunesse],
        align(right)[Scénario Pédagogique : La Boîte à Merveilles (3e–4e–5e AEP)],
      )
      #line(length: 100%, stroke: 0.4pt + rgb("#94a3b8"))
    ]
  },
  footer: context {
    set text(size: 8.2pt, fill: rgb("#475569"))
    line(length: 100%, stroke: 0.4pt + rgb("#94a3b8"))
    v(3pt)
    grid(
      columns: (1fr, 1fr),
      align(left)[Module M103 — Pr. Mohammed BOUAZZA],
      align(right)[Page #counter(page).display("1 / 1", both: true)],
    )
  },
)

#set text(
  font: ("Segoe UI", "Calibri", "Arial"),
  size: 9.4pt,
  fill: rgb("#0f172a"),
  lang: "fr",
)

#set par(justify: true, leading: 0.58em)
#set heading(numbering: "1.")

#let primary = rgb("#1e293b")
#let accent = rgb("#334155")
#let border-col = rgb("#94a3b8")

#show heading.where(level: 1): it => {
  v(5pt)
  block(
    width: 100%,
    fill: rgb("#f1f5f9"),
    stroke: (left: 4pt + primary, bottom: 0.9pt + primary, top: 0.4pt + border-col, right: 0.4pt + border-col),
    inset: (x: 10pt, y: 5.5pt),
    radius: 2pt,
    breakable: false,
    text(fill: primary, weight: "bold", size: 10.8pt, it),
  )
  v(3pt)
}

#show heading.where(level: 2): it => {
  v(4pt)
  text(fill: primary, weight: "bold", size: 9.8pt, underline(offset: 2pt, stroke: 0.5pt + border-col, it))
  v(2pt)
}

#let encadre(titre, corps) = block(
  width: 100%,
  fill: white,
  stroke: (left: 3pt + primary, rest: 0.5pt + border-col),
  inset: 8pt,
  radius: 2pt,
  breakable: false,
  [
    #text(weight: "bold", fill: primary, titre) \
    #corps
  ],
)

#let citation(texte) = block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 3pt + accent, rest: 0.4pt + rgb("#cbd5e1")),
  inset: (x: 10pt, y: 7pt),
  radius: 2pt,
  breakable: false,
  text(style: "italic", fill: primary, texte),
)

// ==================== PAGE 1 : COUVERTURE, GROUPE & SUPPORT ====================
#block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 5pt + primary, rest: 0.9pt + primary),
  inset: 13pt,
  radius: 3pt,
  [
    #text(size: 8.2pt, weight: "bold", fill: accent)[UNIVERSITÉ MOULAY ISMAÏL — ÉCOLE NORMALE SUPÉRIEURE DE MEKNÈS • MASTER M-PINEP (S1)]
    #v(3pt)
    #text(size: 15.5pt, weight: "bold", fill: primary)[Scénario Pédagogique & Analyse Interprétative autour d'un Extrait Littéraire]
    #v(3pt)
    #text(size: 10pt, fill: accent)[
      Support choisi : _La Boîte à Merveilles_ (extrait adapté) d'Ahmed Sefrioui — Classe commune (3e, 4e et 5e AEP)
    ]
  ],
)

#v(5pt)

#encadre("Identification du Travail de Groupe (Module M103 — Pr. M. BOUAZZA)", [
  #grid(
    columns: (1fr, 1fr),
    gutter: 6pt,
    [
      *Membres du groupe (3 à 4 noms) :* \
      1. `.............................................` \
      2. `.............................................`
    ],
    [
      3. `.............................................` \
      4. `.............................................` \
      *Public cible :* Classe multiniveau (3e, 4e, 5e AEP)
    ],
  )
])

#v(4pt)

= Présentation du support choisi et situation de classe

*Œuvre de référence :* _La Boîte à Merveilles_ d'Ahmed Sefrioui (1954), roman autobiographique marocain d'expression française.

*Justification du choix (extrait adapté au primaire) :* Bien que l'œuvre intégrale soit étudiée au secondaire, le choix d'un *extrait court et ciblé du Chapitre I* (le moment où le jeune Sidi Mohammed, âgé de 6 ans, ouvre sa boîte secrète contenant ses trésors modestes) répond pleinement aux besoins d'une classe primaire commune (3e, 4e et 5e AEP). Le narrateur-enfant partage l'univers affectif des élèves : le besoin d'avoir un espace à soi, la valeur affective des petits objets ordinaires et le pouvoir de l'imaginaire pour surmonter la solitude.

#encadre("Extrait retenu (Chapitre I — Version claire et adaptée pour l'écoute en 3e, 4e et 5e AEP)", [
  #set text(size: 9.8pt)
  #set par(leading: 0.68em)
  _« J'avais peut-être six ans. Ma mémoire était une cire fraîche et les moindres événements s'y gravaient en images ineffaçables. Il me reste cet album pour égayer ma solitude. [...]_ \
  _Ma *Boîte à Merveilles* contenait des *boules de verre*, des *anneaux de cuivre*, un *minuscule cadenas sans clé*, des *clous à tête dorée*, des *encriers vides*, des *boutons décorés* et des *boutons sans décor*._ \
  _Tous ces objets m'étaient chers : dès que je soulevais le couvercle, *ils me parlaient*, devenaient *mes amis* et me transportaient dans un monde où *je n'étais plus jamais seul*. »_
  #v(3pt)
  #line(length: 100%, stroke: 0.4pt + rgb("#cbd5e1"))
  #set text(size: 8.4pt)
  *Lexique d'appui (à projeter au DataShow) :* *Cire fraîche* (mémoire qui retient tout) • *Égayer ma solitude* (rendre plus joyeux quand on est seul) • *Cabochon / boule de verre* (bille brillante) • *Cadenas* (petite serrure).
])

#encadre("Enrichissement visuel : Présentation PowerPoint (PPT) & DataShow", [
  Oui, l'insertion d'images dans un *diaporama PowerPoint projeté au DataShow* enrichit fortement la séance en classe commune (3e–4e–5e AEP) :
  - *Slide 1 (Couverture du roman) :* Montrer la couverture de _La Boîte à Merveilles_ et situer le jeune Sidi Mohammed (6 ans, Fès).
  - *Slide 2 (Images des objets) :* Afficher des photos réelles (billes de verre, anneaux de cuivre, vieux cadenas, boutons, clous dorés) pour lever les obstacles lexicaux sans traduire mot à mot.
  - *Slide 3 (Texte projeté) :* Afficher l'extrait en gros caractères lors de la *2ème écoute* et du débat (*Après l'écoute*) pour aider les élèves à justifier leurs réponses par des indices du texte.
])

// ==================== PAGE 2 : INTÉRÊT DIDACTIQUE & ÂGE / DIFFÉRENCIATION ====================
#pagebreak()
= Intérêt didactique et différenciation selon l'âge (3e, 4e et 5e AEP)

== Pourquoi cet extrait est-il pertinent en classe multiniveau ?
Cet extrait permet de travailler simultanément cinq dimensions essentielles de la didactique de la littérature de jeunesse :
1. *La compréhension de l'histoire et de ses implicites* (pourquoi des objets sans valeur marchande deviennent-ils des « merveilles » ?).
2. *Les émotions du personnage et celles du lecteur* (solitude, attachement, consolation par l'imaginaire).
3. *L'identification, l'empathie et la prise de distance* vis-à-vis du jeune Sidi Mohammed.
4. *Les représentations culturelles et sociales* (enfance modeste dans la médina marocaine, valorisation du patrimoine sans folklore réducteur).
5. *L'accompagnement d'un sujet sensible* : la solitude et l'isolement chez l'enfant.

== L'âge : un repère pour différencier en 3e, 4e et 5e AEP
Un même extrait entendu en classe commune donne lieu à des niveaux de lecture complémentaires selon la maturité linguistique et cognitive des élèves :

#table(
  columns: (auto, 1fr, 1fr),
  inset: 5.5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Niveau*], [*Ce que l'élève repère prioritairement*], [*Objectif d'accompagnement*],
  [*3e AEP* \ _(8–9 ans)_], [Les objets concrets cités dans la boîte (clous, boutons, billes de verre) et le fait que l'enfant est seul.], [Nommer les objets, comprendre l'action concrète (*compréhension littérale*).],
  [*4e AEP* \ _(9–10 ans)_], [Le contraste entre la banalité des objets et le mot « merveilles » ; le sentiment de solitude.], [Relier l'objet à l'émotion (*compréhension du comportement*).],
  [*5e AEP* \ _(10–11 ans)_], [La fonction symbolique de la boîte : l'imagination transforme la solitude en amitié et en refuge.], [Formuler une *interprétation* justifiée par des indices du texte.],
)

*Question commune posée au groupe-classe :* _« Pourquoi Sidi Mohammed appelle-t-il une simple boîte de vieux boutons et de clous sa "boîte à merveilles" ? »_

#table(
  columns: (auto, 1fr, auto),
  inset: 5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Élève*], [*Réponse attendue en classe*], [*Niveau de compréhension*],
  [3e AEP], [Parce qu'il aime beaucoup ses billes, ses boutons et ses clous.], [Compréhension de l'action / goût],
  [4e AEP], [Parce que quand il ouvre la boîte, il ne se sent plus seul.], [Compréhension émotionnelle],
  [5e AEP], [Parce que son imagination transforme des objets ordinaires en vrais amis qui le consolent.], [Compréhension interprétative et symbolique],
)

#citation("Posture de l'enseignant : « L'enseignant ne doit pas rejeter la réponse de l'élève de 3e AEP comme insuffisante. Il s'appuie sur la réponse littérale pour guider progressivement la classe vers l'interprétation symbolique, rendant le texte accessible sans en appauvrir la richesse. »")

// ==================== PAGE 3 : DÉROULEMENT AVANT / PENDANT / APRÈS L'ÉCOUTE ====================
#pagebreak()
= Scénario pédagogique : Avant, Pendant et Après l'écoute (45 min)

#table(
  columns: (auto, auto, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Phase*], [*Durée*], [*Déroulement, consignes et différenciation (3e / 4e / 5e AEP)*],
  [*1. Avant l'écoute* \ _Mise en projet & horizons d'attente_], [10 min], [
    • *Support PPT / DataShow + Objet réel :* L'enseignant projette la couverture du roman sur PowerPoint (DataShow) et pose une boîte fermée sur le bureau : _« À votre avis, que peut-on cacher de précieux dans cette boîte ? »_ \
    • *Vocabulaire illustré (Slide 2 du PPT) :* Projection des images des objets (_boule de verre, bouton, cadenas, anneau de cuivre, clou doré_) pour faciliter la compréhension en 3e–4e–5e AEP. \
    • *Différenciation :* Les 3e AEP nomment des objets concrets ; les 4e–5e AEP formulent des hypothèses sur le lien affectif (« un souvenir », « un secret »).
  ],
  [*2. Pendant l'écoute* \ _Compréhension globale & guidée_], [15 min], [
    • *1ère écoute (sans texte projeté) :* Lecture lente et expressive par l'enseignant. Consigne globale : _« De qui parle-t-on ? Que fait l'enfant ? »_ \
    • *2ème écoute (active, avec texte et images projetés au DataShow) :* \
      – *3e AEP :* Cocher sur une fiche illustrée les objets cités dans la boîte (bouton, cadenas, clou, boule de verre). \
      – *4e AEP :* Repérer comment l'enfant se sent avant et après l'ouverture de la boîte. \
      – *5e AEP :* Relever au tableau/DataShow l'expression qui montre que les objets ont un rôle spécial (_« ils me parlaient, devenaient mes amis »_).
  ],
  [*3. Après l'écoute* \ _Interprétation & réinvestissement_], [20 min], [
    • *Mise en commun et débat interprétatif (extrait projeté au DataShow) :* Confrontation des réponses de la question centrale (explicite → implicite → inférence) en pointant les indices sur la diapositive. \
    • *Réception personnelle (sans obligation d'identification) :* _« Avez-vous déjà gardé un petit objet sans valeur ? Pourquoi plaît-il ? »_ (en restant sur le plaisir de l'objet, sans forcer les confidences intimes). \
    • *Trace écrite / Production différenciée :* \
      – *3e AEP :* Dessiner sa propre « boîte à merveilles » et légender 3 objets. \
      – *4e AEP :* Compléter 3 phrases à trous résumant l'extrait. \
      – *5e AEP :* Rédiger 3 à 4 lignes : _« Si mes objets pouvaient parler, que me diraient-ils ? »_
  ],
)

#encadre("Rôle de la lecture orale dans une classe commune", [
  Le passage par l'écoute (plutôt que la lecture autonome immédiate) met *tous les élèves sur un pied d'égalité* dès le début de la séance : même les élèves de 3e AEP ou les petits lecteurs accèdent pleinement à la musicalité du texte et aux émotions de Sidi Mohammed.
])

// ==================== PAGE 4 : EXPLICITE, IMPLICITE & INFÉRENCE ====================
#pagebreak()
= Comprendre : explicite, implicite et inférence

== De l'explicite à l'implicite
- *L'explicite* regroupe les informations dites directement dans l'extrait : Sidi Mohammed a environ six ans ; sa boîte contient des boules de verre, des anneaux de cuivre, un cadenas sans clé, des clous et des boutons.
- *L'implicite* regroupe ce que l'auteur ne formule pas directement mais que l'élève découvre grâce aux indices :
  1. _Pourquoi Sidi Mohammed garde-t-il un « cadenas sans clé » ou des « encriers vides » ?_ (Un adulte les jetterait, mais pour l'enfant, l'utilité réelle ne compte pas : c'est la valeur imaginaire qui prime).
  2. _Pourquoi dit-il que ces objets « deviennent ses amis » ?_ (Parce qu'il manque de compagnons de jeu dans la maison et compense cette absence).

== L'inférence : comment l'élève construit-il le sens ?
L'inférence consiste à relier des indices du texte à ses propres connaissances du monde pour déduire une information non écrite explicitement.

*Question d'inférence travaillée en classe (4e–5e AEP) :* _« La famille de Sidi Mohammed est-elle riche ? L'enfant est-il entouré de beaucoup d'amis ? Justifie avec des indices. »_

#table(
  columns: (1fr, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Indices prélevés dans l'extrait*], [*Inférence construite par l'élève*],
  [• « clous », « boutons », « encriers vides », « cadenas sans clé »], [Ses jouets ne sont pas achetés dans un magasin : il appartient probablement à un milieu modeste et recycle de petits objets trouvés.],
  [• « égayer ma solitude », « devenaient mes amis », « je n'étais plus jamais seul »], [L'enfant souffre de solitude au quotidien ; la boîte joue le rôle d'un refuge affectif et d'un compagnon imaginaire.],
)

*Distinction pédagogique essentielle :* Une inférence n'est pas une invention libre. Si un élève répond _« Il a mis un cadenas pour fermer sa chambre »_, l'enseignant lui fait relire l'indice _« un minuscule cadenas sans clé »_ pour vérifier que toute interprétation doit s'appuyer sur le texte.

#citation("« Comprendre un texte littéraire, ce n'est pas seulement retrouver les mots écrits par l'auteur ; c'est aussi découvrir ce qu'il n'a pas dit directement, en s'appuyant sur les indices qu'il a semés. »")

// ==================== PAGE 5 : ÉMOTIONS, IDENTIFICATION & REPRÉSENTATIONS ====================
#pagebreak()
= Émotions, postures de réception et représentations sociales

== Identification, empathie et distanciation
Après l'écoute, les élèves réagissent différemment face à Sidi Mohammed. L'enseignant accueille cette diversité de réceptions :

#table(
  columns: (1.2fr, 1fr),
  inset: 5.5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Réaction possible d'un élève en classe*], [*Posture de réception*],
  [« Moi aussi j'ai une boîte avec des billes et des cailloux que je cache ! »], [*Identification positive* (l'élève se reconnaît dans le héros)],
  [« Je comprends qu'il soit triste d'être seul et que sa boîte lui fasse du bien. »], [*Empathie* (il comprend l'émotion sans être exactement dans la même situation)],
  [« Moi, je n'aimerais pas jouer tout seul avec des boutons, je préfère le football avec mes amis. »], [*Distanciation* (il observe le personnage sans partager son choix)],
)

*Principe fondamental :* L'identification n'est pas obligatoire. Un élève de 5e AEP peut parfaitement comprendre la logique de Sidi Mohammed tout en préférant d'autres jeux. L'enseignant doit donc distinguer clairement :
- *L'identification* : _je me reconnais dans ce personnage._
- *L'empathie* : _je comprends ce qu'il ressent._
- *La distanciation* : _j'observe le personnage avec recul et esprit critique._

== Représentations sociales, diversité culturelle et sujets sensibles
- *Miroir culturel et social sans stéréotypes :* _La Boîte à Merveilles_ ancre l'apprentissage du français dans un *contexte culturel marocain familier* (la médina, les objets simples du quotidien, la mémoire d'enfance). L'enseignant veille à ne pas réduire ce milieu modeste à une image misérabiliste : la richesse de Sidi Mohammed réside dans sa créativité, sa sensibilité poétique et sa vie intérieure.
- *Accompagnement d'un sujet sensible (la solitude de l'enfant) :* Dans une classe primaire, certains élèves peuvent vivre un isolement réel ou une difficulté familiale. L'enseignant *ne doit jamais obliger un élève à raconter une souffrance personnelle* devant ses camarades pour prouver qu'il a compris le texte. On travaille sur les émotions _du personnage_ (« Comment Sidi Mohammed transforme-t-il sa solitude ? »), offrant ainsi un cadre littéraire sécurisant et respectueux de l'intimité de chacun.

#citation("« La littérature de jeunesse permet à l'enfant de rencontrer des émotions, de les observer et de les comprendre, sans qu'il soit nécessaire de les exposer publiquement. L'enseignant accueille les réactions ; il ne prescrit pas les sentiments. »")

// ==================== PAGE 6 : SYNTHÈSE INTERPRÉTATIVE & ÉVALUATION ====================
#pagebreak()
= Synthèse interprétative et grille d'évaluation de la séance

== Synthèse des interprétations construites en classe
À l'issue des trois temps de la séance (*Avant / Pendant / Après l'écoute*), la classe aboutit à une lecture plurielle de l'extrait :
1. *Sens littéral (3e AEP) :* Un petit garçon de 6 ans garde des objets simples dans une boîte qui lui tient compagnie.
2. *Sens affectif et psychologique (4e AEP) :* La boîte est un objet transitionnel et rassurant : elle apaise le sentiment de solitude de l'enfant.
3. *Sens symbolique et poétique (5e AEP) :* L'imaginaire littéraire possède un pouvoir créateur capable de transformer le banal (« des boutons sans décor ») en merveilleux. C'est toute la définition même du titre du roman d'Ahmed Sefrioui.

== Grille d'évaluation formative différenciée (Fin de séance)
#table(
  columns: (auto, 1fr, 1fr),
  inset: 5.5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Niveau*], [*Critère de réussite principal*], [*Indicateur observable*],
  [*3e AEP*], [Compréhension littérale après écoute], [Identifie correctement au moins 3 objets de la boîte et nomme le personnage principal.],
  [*4e AEP*], [Compréhension des émotions et du lien objet/sentiment], [Explique avec ses mots pourquoi Sidi Mohammed ouvre sa boîte lorsqu'il est seul.],
  [*5e AEP*], [Capacité d'inférence et d'interprétation justifiée], [Justifie par un indice du texte que ces objets ordinaires deviennent « des amis » grâce à l'imagination.],
)

#v(6pt)
#encadre("Conclusion générale", [
  Le choix d'un extrait ciblé de _La Boîte à Merveilles_ dans une classe commune de 3e, 4e et 5e AEP illustre parfaitement la démarche de la littérature de jeunesse : partir d'un *récit proche de l'âge et de la culture des élèves*, structurer l'écoute en trois temps (*Avant, Pendant, Après*), et accompagner chacun — de la simple identification des objets jusqu'à l'interprétation symbolique — dans le respect de sa sensibilité.
])
