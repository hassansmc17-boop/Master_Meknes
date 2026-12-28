// Scénario Pédagogique & Analyse Interprétative — La Boîte à Merveilles (Extrait)
// Master M-PINEP (ENS Meknès) — Littérature d'Enfance et de Jeunesse (Pr. M. BOUAZZA)
// Version enrichie & détaillée — 10 pages

#set document(
  title: "Scénario Pédagogique : La Boîte à Merveilles (3e, 4e, 5e AEP)",
  author: "Master M-PINEP - ENS Meknès",
)

#set page(
  paper: "a4",
  margin: (top: 1.75cm, bottom: 1.7cm, left: 1.75cm, right: 1.75cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.3pt, fill: rgb("#475569"))
      #grid(
        columns: (1fr, 1fr),
        align(left)[Master M-PINEP — Didactique de la Littérature de Jeunesse],
        align(right)[Scénario Pédagogique : La Boîte à Merveilles (3e–4e–5e AEP)],
      )
      #line(length: 100%, stroke: 0.4pt + rgb("#94a3b8"))
    ]
  },
  footer: context {
    set text(size: 8.3pt, fill: rgb("#475569"))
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
  size: 9.8pt,
  fill: rgb("#0f172a"),
  lang: "fr",
)

#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.")

#let primary = rgb("#1e293b")
#let accent = rgb("#334155")
#let border-col = rgb("#94a3b8")

#show heading.where(level: 1): it => {
  v(6pt)
  block(
    width: 100%,
    fill: rgb("#f1f5f9"),
    stroke: (left: 4pt + primary, bottom: 0.9pt + primary, top: 0.4pt + border-col, right: 0.4pt + border-col),
    inset: (x: 10pt, y: 6pt),
    radius: 2pt,
    breakable: false,
    text(fill: primary, weight: "bold", size: 11.2pt, it),
  )
  v(4pt)
}

#show heading.where(level: 2): it => {
  v(5pt)
  text(fill: primary, weight: "bold", size: 10.2pt, underline(offset: 2pt, stroke: 0.5pt + border-col, it))
  v(2pt)
}

#let encadre(titre, corps) = block(
  width: 100%,
  fill: white,
  stroke: (left: 3pt + primary, rest: 0.5pt + border-col),
  inset: 9pt,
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

// ==================== PAGE 1 : PAGE DE GARDE & SOMMAIRE ====================
#align(center, image("/logo-scaled.png", width: 52%))
#v(4pt)
#block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 5pt + primary, rest: 0.9pt + primary),
  inset: 14pt,
  radius: 4pt,
  [
    #text(size: 9pt, weight: "bold", fill: accent)[MASTER PÉDAGOGIE INNOVANTE DE L'ENSEIGNEMENT PRIMAIRE (M-PINEP — S1)]
    #v(5pt)
    #text(size: 16.5pt, weight: "bold", fill: primary)[Scénario Pédagogique & Analyse Interprétative autour d'un Extrait Littéraire]
    #v(4pt)
    #text(size: 10.2pt, fill: accent)[
      Support choisi : _La Boîte à Merveilles_ (Extrait du Chapitre I) d'Ahmed Sefrioui \
      Dispositif : Classe commune multiniveau (3e, 4e et 5e AEP) • Enrichissement PPT & DataShow
    ]
  ],
)

#v(8pt)

#encadre("Identification du Travail de Groupe (Module M103 — Pr. Mohammed BOUAZZA)", [
  #grid(
    columns: (1fr, 1fr),
    gutter: 8pt,
    [
      *Membres du groupe (3 à 4 noms) :* \
      1. `.............................................` \
      2. `.............................................`
    ],
    [
      3. `.............................................` \
      4. `.............................................` \
      *Année universitaire :* 2026 – 2027
    ],
  )
])

#v(8pt)
#outline(title: "Sommaire du Rapport", indent: 1.2em, depth: 1)
#v(8pt)

#encadre("Note méthodologique : Pourquoi ce choix pour le primaire ?", [
  Présenter un roman patrimonial marocain en classe primaire ne consiste pas à étudier l'œuvre intégrale comme au lycée, mais à *sélectionner un extrait court, expressif et proche de l'âge affectif des élèves* (Sidi Mohammed à 6 ans). Grâce à l'écoute guidée (*Avant / Pendant / Après l'écoute*) et à l'appui visuel d'un diaporama PowerPoint projeté au DataShow, tous les élèves — de la 3e à la 5e AEP — accèdent à la richesse du texte et construisent leurs propres interprétations.
])

// ==================== PAGE 2 : PRÉSENTATION DU SUPPORT & EXTRAIT ====================
#pagebreak()
= Présentation du support littéraire et extrait retenu

== Fiche d'identité de l'œuvre et situation de classe
#table(
  columns: (auto, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Élément*], [*Description*],
  [*Titre & Auteur*], [_La Boîte à Merveilles_ — Ahmed Sefrioui (1954), roman autobiographique marocain.],
  [*Personnage principal*], [Sidi Mohammed, un petit garçon de 6 ans vivant à Fès (Dar Chouafa), rêveur et solitaire.],
  [*Public cible*], [Classe commune regroupant des élèves de *3e, 4e et 5e AEP* (âgés de 8 à 11 ans).],
  [*Modalité de présentation*], [Lecture expressive à voix haute + *Diaporama PowerPoint projeté au DataShow* + boîte réelle.],
)

#v(4pt)

== Texte de l'extrait retenu (Chapitre I — Version claire pour l'écoute)
#grid(
  columns: (2.35fr, auto, 0.95fr),
  gutter: 6pt,
  align: horizon,
  encadre("Extrait didactisé : Les trésors de la Boîte à Merveilles", [
    #set text(size: 9.4pt)
    #set par(leading: 0.66em)
    _« J'avais peut-être six ans. Ma mémoire était une cire fraîche et les moindres événements s'y gravaient en images ineffaçables. Il me reste cet album pour égayer ma solitude. [...]_

    _Ma *Boîte à Merveilles* contenait des *boules de verre*, des *anneaux de cuivre*, un *minuscule cadenas sans clé*, des *clous à tête dorée*, des *encriers vides*, des *boutons décorés* et des *boutons sans décor*._

    _Tous ces objets m'étaient chers : dès que je soulevais le couvercle, *ils me parlaient*, devenaient *mes amis* et me transportaient dans un monde où *je n'étais plus jamais seul*. »_

    #v(3pt)
    #line(length: 100%, stroke: 0.4pt + rgb("#cbd5e1"))
    #set text(size: 8.3pt)
    *Lexique d'appui (affiché au DataShow) :* \
    • *Cire fraîche* : mémoire d'enfant qui retient très facilement. \
    • *Égayer ma solitude* : rendre sa vie plus joyeuse quand on est seul. \
    • *Boules de verre / cabochons* : billes transparentes ou colorées. \
    • *Cadenas sans clé* : petite serrure qui ne ferme plus mais qui plaît à l'enfant.
  ]),
  align(center + horizon, [
    #text(size: 16pt, weight: "bold", fill: primary)[←] \
    #text(size: 7.5pt, weight: "bold", fill: accent)[Extrait]
  ]),
  align(center + horizon, [
    #block(
      stroke: 0.7pt + border-col,
      radius: 3pt,
      clip: true,
      image("/cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/couverture_boite_a_merveilles.jpg", width: 100%),
    )
    #v(2pt)
    #text(size: 7.8pt, weight: "bold", fill: accent)[Roman intégral (1954)]
  ]),
)

// ==================== PAGE 3 : DISPOSITIF PPT & DATASHOW ====================
#pagebreak()
= Enrichissement visuel : PowerPoint (PPT) & DataShow

En classe primaire multiniveau (3e, 4e et 5e AEP), l'extrait seul à l'oral peut présenter des difficultés lexicales. L'enseignant utilise donc un *diaporama PowerPoint projeté au DataShow* en complément d'une véritable boîte posée sur le bureau.

== Scénarisation des diapositives (Slide par Slide)
#table(
  columns: (auto, auto, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Slide*], [*Moment*], [*Contenu visuel projeté & objectif pédagogique*],
  [*Slide 1*], [Avant l'écoute], [*Couverture du roman* + portrait illustré d'un enfant dans une médina marocaine. Permet de situer le personnage (Sidi Mohammed, 6 ans) et d'éveiller l'horizon d'attente.],
  [*Slide 2*], [Avant l'écoute], [*Mosaïque d'images réelles des objets* : billes de verre, anneaux de cuivre, vieux cadenas, boutons, clous dorés, encriers. Lève les obstacles de vocabulaire sans traduction littérale en arabe.],
  [*Slide 3*], [Pendant l'écoute \ _(2ème écoute)_], [*Texte de l'extrait en gros caractères* avec les mots-clés mis en évidence. Aide les élèves de 4e et 5e AEP à suivre visuellement la lecture expressive.],
  [*Slide 4*], [Après l'écoute], [*Questions d'interprétation & tableau d'indices* projetés au mur pour guider le débat collectif et valider les inférences.],
)

== Intérêt didactique global du support
Cet extrait travaillé avec le DataShow permet de développer cinq compétences majeures :
1. *Compréhension fine* : distinguer ce que le texte dit explicitement de ce qu'il suggère.
2. *Éducation émotionnelle* : identifier et nommer la solitude, l'attachement et la consolation.
3. *Postures de lecture* : expérimenter l'identification, l'empathie et la distanciation critique.
4. *Ouverture culturelle* : valoriser la littérature marocaine francophone dès le primaire sans stéréotypes.
5. *Différenciation pédagogique* : offrir à trois niveaux (3e, 4e, 5e AEP) une porte d'entrée adaptée.

// ==================== PAGE 4 : L'ÂGE & DIFFÉRENCIATION ====================
#pagebreak()
= L'âge comme repère de différenciation (3e, 4e et 5e AEP)

== Trois niveaux de lecture pour un même extrait
Comme le souligne le modèle de la séance pratique, l'âge est un repère évolutif, jamais une frontière rigide. Dans une classe commune, un même récit suscite des lectures complémentaires :

#table(
  columns: (auto, 1fr, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Niveau*], [*Ce que l'élève perçoit spontanément*], [*Accompagnement de l'enseignant*],
  [*3e AEP* \ _(8–9 ans)_], [Les objets concrets cités dans la boîte (boutons, billes, clous) et le fait que le garçon joue seul.], [Aider à nommer et classer les objets ; vérifier la *compréhension littérale*.],
  [*4e AEP* \ _(9–10 ans)_], [Le décalage entre des objets sans valeur et le terme « merveilles » ; l'émotion de solitude.], [Relier les objets aux sentiments du héros (*compréhension du comportement*).],
  [*5e AEP* \ _(10–11 ans)_], [La dimension symbolique : l'imaginaire transforme des objets inertes en amis vivants.], [Guider vers une *interprétation justifiée* par des indices précis du texte.],
)

== Exemple concret de progression en classe
*Question posée à toute la classe :* _« Pourquoi Sidi Mohammed appelle-t-il une simple boîte de vieux boutons et de clous sa "boîte à merveilles" ? »_

#table(
  columns: (auto, 1.3fr, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Élève*], [*Réponse formulée en classe*], [*Niveau d'analyse*],
  [Élève A (3e AEP)], [« Parce qu'il aime beaucoup ses billes, ses boutons et ses clous. »], [Compréhension de l'action / goût],
  [Élève B (4e AEP)], [« Parce que quand il ouvre sa boîte, il n'est plus triste ni seul. »], [Compréhension émotionnelle],
  [Élève C (5e AEP)], [« Parce que son imagination transforme des objets ordinaires en amis qui lui parlent. »], [Compréhension interprétative et symbolique],
)

#citation("« L'enseignant ne considère jamais la réponse de l'élève A comme fausse ou insuffisante : il la valorise et s'appuie sur elle pour amener progressivement la classe vers l'interprétation symbolique, rendant le texte accessible sans en appauvrir la richesse. »")

// ==================== PAGE 5 : DÉROULEMENT DE LA SÉANCE (AVANT / PENDANT / APRÈS) ====================
#pagebreak()
= Scénario pédagogique détaillé : Avant, Pendant et Après l'écoute

*Durée totale :* 90 minutes (*3 phases de 30 min chacune*) • *Organisation :* Travail collectif, individuel différencié puis mise en commun.

== Phase 1 : Avant l'écoute — Mise en projet et horizons d'attente (30 min)
- *Action de l'enseignant :* Pose une véritable boîte fermée sur le bureau et projette la *Slide 1* (couverture de _La Boîte à Merveilles_).
- *Question d'amorce :* _« Voici une boîte fermée. À votre avis, qu'est-ce qu'un enfant de 6 ans peut cacher de précieux à l'intérieur ? »_
- *Activation du lexique (Slide 2) :* Projection des images des objets (_bille de verre, anneau, cadenas, bouton, clou doré_). Les 3e AEP les nomment ; les 4e–5e AEP formulent des hypothèses sur pourquoi on garde de tels objets.

== Phase 2 : Pendant l'écoute — Compréhension globale et active (30 min)
- *1ère écoute (sans texte affiché) :* L'enseignant lit l'extrait lentement, avec intonation. Consigne globale : _« De qui parle cette histoire ? Que fait l'enfant avec sa boîte ? »_
- *2ème écoute (Slide 3 projetée avec l'extrait) :* Chaque niveau reçoit une tâche précise :
  - *3e AEP :* Cocher sur sa fiche les objets entendus dans la boîte.
  - *4e AEP :* Souligner les mots qui montrent comment Sidi Mohammed se sent *avant* et *après* avoir ouvert sa boîte.
  - *5e AEP :* Relever les deux expressions qui montrent que les objets deviennent vivants pour lui (_« ils me parlaient »_, _« devenaient mes amis »_).

== Phase 3 : Après l'écoute — Débat interprétatif et réinvestissement (30 min)
- *Débat collectif (Slide 4) :* Confrontation des réponses à partir des indices du texte projeté.
- *Réception personnelle (sans intrusion) :* _« Avez-vous déjà gardé un petit objet ordinaire qui vous plaît beaucoup ? »_ (accueil bienveillant des réactions).
- *Production écrite différenciée :*
  - *3e AEP :* Dessiner sa boîte et écrire le nom de 3 objets.
  - *4e AEP :* Compléter un court texte à trous résumant l'extrait.
  - *5e AEP :* Rédiger 3 à 4 phrases : _« Si un objet de ta boîte pouvait parler, que te dirait-il ? »_

// ==================== PAGE 6 : FICHES ÉLÈVES DIFFÉRENCIÉES ====================
#pagebreak()
= Fiches d'activités élèves (Prêtes pour la séance)

#encadre("Fiche Niveau 1 — 3e AEP (Repérage concret après écoute)", [
  *Consigne :* Entoure uniquement les objets qui se trouvent dans la boîte de Sidi Mohammed : \
  #v(3pt)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 6pt,
    [☐ Des boules de verre \ ☐ Un ballon de foot],
    [☐ Un minuscule cadenas \ ☐ Une télévision],
    [☐ Des boutons décorés \ ☐ Des clous à tête dorée],
  )
  #v(4pt)
  *Production :* Dessine ta boîte à merveilles au verso et écris 3 mots : `............`, `............`, `............`.
])

#v(6pt)

#encadre("Fiche Niveau 2 — 4e AEP (Compréhension des émotions & synthèse)", [
  *1. Réponds par Vrai ou Faux :* \
  • Sidi Mohammed a beaucoup d'amis dans la maison. (`Vrai / Faux`) \
  • Quand il ouvre sa boîte, il oublie sa solitude. (`Vrai / Faux`) \
  *2. Complète avec les mots du texte :* _solitude – amis – couvercle_. \
  « Dès que Sidi Mohammed soulève le `............`, ses objets deviennent ses `............` et chassent sa `............`. »
])

#v(6pt)

#encadre("Fiche Niveau 3 — 5e AEP (Inférence & expression écrite)", [
  *1. Question d'interprétation :* Pourquoi le garçon garde-t-il un _« cadenas sans clé »_ et des _« encriers vides »_ ? \
  `................................................................................................` \
  *2. Expression écrite (3 à 4 lignes) :* Imagine que les objets de ta boîte se mettent à parler. Que te racontent-ils ? \
  `................................................................................................` \
  `................................................................................................`
])

// ==================== PAGE 7 : EXPLICITE, IMPLICITE & INFÉRENCE ====================
#pagebreak()
= Comprendre : explicite, implicite et inférence

== L'explicite et l'implicite dans l'extrait
- *L'explicite* concerne les informations directement écrites : l'âge du narrateur (six ans), la liste précise des objets (boules de verre, anneaux de cuivre, cadenas sans clé, clous dorés, encriers vides, boutons).
- *L'implicite* désigne les informations suggérées que l'élève doit reconstruire :
  - _Pourquoi des objets cassés ou vides (« sans clé », « vides ») ont-ils de la valeur ?_ → Parce que la valeur affective et poétique d'un objet pour un enfant ne dépend pas de son utilité pratique ni de son prix.
  - _Pourquoi parle-t-il de « monde où je n'étais plus jamais seul » ?_ → Parce que la vie réelle lui paraît silencieuse ou isolée, et que l'imaginaire lui offre un espace de liberté.

== L'inférence : relier indices du texte et connaissances
#table(
  columns: (1fr, 1fr),
  inset: 6.5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Indices relevés dans l'extrait*], [*Inférence construite et justifiée*],
  [• « clous », « boutons », « encriers vides », « cadenas sans clé »], [*Situation matérielle modeste :* la famille n'achète pas de jouets coûteux ; l'enfant collecte et réinvente des objets du quotidien.],
  [• « égayer ma solitude », « devenaient mes amis », « plus jamais seul »], [*Besoin affectif :* l'enfant manque de pairs de son âge et compense cette solitude par un jeu symbolique très riche.],
  [• « mémoire était une cire fraîche »], [*Point de vue rétrospectif :* l'auteur adulte se souvient avec précision et tendresse de son enfance.],
)

#v(4pt)
*Règle de rigueur interprétative :* Toute inférence doit être *justifiée par un indice du texte*. L'enseignant refuse les extrapolations sans appui textuel (par exemple : _« il a volé ces objets »_) en ramenant toujours la classe à l'extrait projeté au DataShow.

#citation("« Comprendre un texte, ce n'est pas seulement retrouver ce que l'auteur a écrit ; c'est aussi découvrir ce qu'il n'a pas dit explicitement, mais qu'il nous a donné les moyens de déduire. »")

// ==================== PAGE 8 : ÉMOTIONS, POSTURES DE RÉCEPTION & SUJET SENSIBLE ====================
#pagebreak()
= Émotions, postures de réception et sujets sensibles

== Identification, empathie et distanciation
L'enseignant veille à respecter la liberté de réception de chaque élève. Tous les enfants n'ont pas à s'identifier au personnage :

#table(
  columns: (1.25fr, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Réaction possible en classe*], [*Posture de réception*],
  [« Moi aussi j'ai une boîte secrète sous mon lit avec mes billes ! »], [*Identification positive* (l'élève se reconnaît dans le personnage)],
  [« Je comprends pourquoi il est content quand il ouvre sa boîte, il se sent moins seul. »], [*Empathie* (il comprend et respecte l'émotion du héros)],
  [« Moi je n'aime pas jouer seul avec des boutons, je préfère jouer dehors en équipe. »], [*Distanciation* (il observe et comprend le héros sans partager son choix)],
)

== Représentations sociales et accompagnement d'un sujet sensible
1. *Représentation culturelle sans stéréotypes :* _La Boîte à Merveilles_ offre un miroir authentique de l'enfance marocaine traditionnelle. L'enseignant évite toute caricature misérabiliste : il montre que la modestie matérielle n'empêche ni la *richesse intérieure*, ni l'*intelligence poétique* de l'enfant.
2. *Accompagner le thème sensible de la solitude :* Certains élèves peuvent ressentir eux-mêmes de la solitude ou vivre une situation familiale délicate. L'enseignant *ne doit jamais demander à un élève de raconter publiquement une souffrance personnelle* pour prouver qu'il a compris le texte. On analyse les émotions _à travers le personnage_ (« Comment Sidi Mohammed trouve-t-il du réconfort ? »), ce qui garantit un cadre pédagogique bienveillant et sécurisant.

#citation("« La littérature permet à l'enfant de rencontrer des émotions, de les observer et de les comprendre, sans qu'il soit nécessaire de les exposer. L'enseignant accueille les réactions ; il ne prescrit pas les sentiments. »")

// ==================== PAGE 9 : SYNTHÈSE INTERPRÉTATIVE & ÉVALUATION ====================
#pagebreak()
= Synthèse des interprétations et évaluation formative

== Synthèse interprétative construite avec la classe
Au terme des phases *Avant / Pendant / Après l'écoute*, la classe commune aboutit à une compréhension à trois étages :
- *Sens littéral (3e AEP) :* Sidi Mohammed possède une boîte contenant des petits objets variés qui lui plaisent.
- *Sens affectif (4e AEP) :* Ces objets l'aident à lutter contre la solitude et lui procurent de la joie.
- *Sens symbolique (5e AEP) :* La « Boîte à Merveilles » est le symbole du *pouvoir de l'imagination* : grâce au regard poétique de l'enfant, le banal devient merveilleux et les objets deviennent des compagnons de vie.

== Grille d'évaluation formative différenciée
#table(
  columns: (auto, 1fr, 1fr, auto),
  inset: 5.5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Niveau*], [*Compétence évaluée*], [*Critère d'observation*], [*Maîtrise*],
  [*3e AEP*], [Compréhension littérale orale], [Repère au moins 3 objets de la boîte sur la fiche illustrée.], [Acquis / En cours],
  [*4e AEP*], [Compréhension émotionnelle], [Explique avec ses mots le lien entre l'ouverture de la boîte et la fin de la solitude.], [Acquis / En cours],
  [*5e AEP*], [Inférence & interprétation], [Justifie par un indice du texte le rôle symbolique des objets (« mes amis »).], [Acquis / En cours],
)

// ==================== PAGE 10 : CONCLUSION & PROLONGEMENTS ====================
#pagebreak()
= Conclusion générale et prolongements pédagogiques

== Bilan de la démarche
Le choix d'un extrait ciblé de _La Boîte à Merveilles_ dans une classe commune de 3e, 4e et 5e AEP montre qu'un grand texte littéraire peut être pleinement accessible au primaire dès lors que l'enseignant :
1. *Sélectionne un passage adapté* à l'âge et à l'univers affectif des élèves (l'enfance de Sidi Mohammed).
2. *Enrichit la médiation* par des supports visuels (diaporama PowerPoint projeté au DataShow + boîte réelle) pour lever les obstacles lexicaux.
3. *Structure l'écoute en trois temps* (*Avant, Pendant, Après l'écoute*) avec des tâches différenciées pour chaque niveau.
4. *Accompagne la construction du sens* de l'explicite vers l'implicite et l'interprétation symbolique, tout en respectant la sensibilité et la liberté de réception de chaque enfant.

== Prolongements possibles sur les séances suivantes
- *Arts plastiques & Expression orale :* Réaliser une véritable « Boîte à Merveilles de la classe » où chaque élève dépose un petit objet ordinaire et le présente oralement en deux phrases.
- *Lecture en réseau :* Comparer cet extrait avec un autre récit d'enfance et d'émotions (ex. _The Rabbit Listened_ de Cori Doerrfeld) pour observer comment un objet ou une présence silencieuse aide à traverser un moment difficile.

#v(10pt)
#encadre("Références pédagogiques du rapport", [
  • *Œuvre support :* Sefrioui, A. (1954). _La Boîte à Merveilles_. Paris : Éditions du Seuil (Chapitre I). \
  • *Modèle didactique de référence :* Bouazza, M. (2026). _Mise en œuvre didactique autour d'un album : The Rabbit Listened (Cori Doerrfeld)_. Master M-PINEP, ENS Meknès.
])
