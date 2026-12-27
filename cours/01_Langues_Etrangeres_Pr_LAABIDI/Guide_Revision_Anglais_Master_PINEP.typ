// Guide de Révision & Exercices Progressifs — Anglais (M101)
// Master PINEP (ENS Meknès) — Semestre 1 — Édition Impression Noir & Blanc

#set document(
  title: "Guide de Révision : Langues Étrangères (Anglais) — M101",
  author: "Master PINEP - ENS Meknès",
)

#set page(
  paper: "a4",
  margin: (top: 1.55cm, bottom: 1.55cm, left: 1.55cm, right: 1.55cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#475569"))
      #grid(
        columns: (1fr, 1fr),
        align(left)[Master PINEP — ENS Meknès (S1)],
        align(right)[Guide de Révision Anglais — M101 (Pr. A. LAABIDI)],
      )
      #line(length: 100%, stroke: 0.4pt + rgb("#94a3b8"))
    ]
  },
  footer: context {
    set text(size: 8.5pt, fill: rgb("#475569"))
    line(length: 100%, stroke: 0.4pt + rgb("#94a3b8"))
    v(3pt)
    grid(
      columns: (1fr, 1fr),
      align(left)[Module M101 — Langues Étrangères (Anglais)],
      align(right)[Page #counter(page).display("1 / 1", both: true)],
    )
  },
)

#set text(
  font: ("Segoe UI", "Calibri", "Arial"),
  size: 9.3pt,
  fill: rgb("#000000"),
  lang: "fr",
)

#set raw(theme: none)
#set par(justify: true, leading: 0.6em)
#set heading(numbering: "1.1.")

// Palette haute lisibilité pour impression Noir & Blanc
#let primary = rgb("#000000")
#let indigo = rgb("#111111")
#let accent = rgb("#222222")
#let border-col = rgb("#333333")

#show heading.where(level: 1): it => {
  v(4pt)
  block(
    width: 100%,
    fill: rgb("#f1f5f9"),
    stroke: (left: 4pt + primary, bottom: 1pt + primary, top: 0.4pt + border-col, right: 0.4pt + border-col),
    inset: (x: 10pt, y: 6pt),
    radius: 2pt,
    breakable: false,
    text(fill: primary, weight: "bold", size: 11.2pt, it),
  )
  v(4pt)
}

#show heading.where(level: 2): it => {
  v(5pt)
  text(fill: primary, weight: "bold", size: 10.2pt, underline(offset: 2pt, stroke: 0.6pt + border-col, it))
  v(2pt)
}

#show raw.where(block: false): it => box(
  fill: rgb("#f1f5f9"),
  stroke: 0.3pt + rgb("#cbd5e1"),
  inset: (x: 3pt, y: 1pt),
  radius: 2pt,
  text(font: ("Consolas", "Courier New"), size: 8.8pt, fill: rgb("#000000"), it),
)

#let memo(titre, corps) = block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 3.5pt + primary, rest: 0.6pt + border-col),
  inset: 7.5pt,
  radius: 2pt,
  breakable: false,
  [
    #text(weight: "bold", fill: primary, [📌 MÉMO : #titre]) \
    #corps
  ],
)

#let astuce(titre, corps) = block(
  width: 100%,
  fill: white,
  stroke: (dash: "dashed", paint: primary, thickness: 0.8pt),
  inset: 7.5pt,
  radius: 2pt,
  breakable: false,
  [
    #text(weight: "bold", fill: primary, [⚠ PIÈGE D'EXAMEN : #titre]) \
    #corps
  ],
)

#let corrige(titre, corps) = block(
  width: 100%,
  fill: rgb("#fafafa"),
  stroke: (left: 3.5pt + accent, rest: 0.6pt + border-col),
  inset: 7.5pt,
  radius: 2pt,
  breakable: false,
  [
    #text(weight: "bold", fill: primary, [✓ #titre]) \
    #corps
  ],
)

#let fiche(titre, corps) = block(
  width: 100%,
  fill: white,
  stroke: 0.8pt + primary,
  inset: 8.5pt,
  radius: 3pt,
  breakable: false,
  [
    #text(weight: "bold", fill: primary, titre) \
    #corps
  ],
)

// ==================== PAGE 1 : COUVERTURE & SOMMAIRE ====================
#block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 5pt + primary, rest: 1pt + primary),
  inset: 14pt,
  radius: 4pt,
  [
    #text(fill: accent, size: 8.5pt, weight: "bold")[UNIVERSITÉ MOULAY ISMAÏL — ÉCOLE NORMALE SUPÉRIEURE DE MEKNÈS]
    #v(3pt)
    #text(fill: primary, size: 16.5pt, weight: "bold")[Guide de Révision : Langues Étrangères (Anglais)]
    #v(4pt)
    #text(fill: indigo, size: 9.8pt)[
      Master Pédagogie Innovante de l'Enseignement Primaire (M-PINEP) — Semestre 1 (Pr. A. LAABIDI) \
      Règles de grammaire • Mémos visuels • Vocabulaire des 4 textes • Exercices progressifs corrigés
    ]
  ],
)

#v(5pt)

#fiche("Contenu basé sur les supports officiels du module M101", [
  Ce guide synthétise les *4 dossiers PDF et le TD* du Pr. LAABIDI pour une révision rapide et imprimable en Noir & Blanc :
  1. *Les 5 leçons de grammaire du semestre* : *Present Simple vs. Continuous*, *Past Simple vs. Continuous* (+ *Stative Verbs*), *Present Perfect Continuous*, *Past Perfect vs. Past Perfect Continuous*, et *Comparative Adjectives*.
  2. *Mémos de vocabulaire pédagogique* : les mots-clés essentiels des 4 textes (*Early Reading Habits*, *Inclusive Education*, *Parental Involvement*, *Classroom Management*).
  3. *Exercices progressifs (Niveaux 1 → 2 → 3 Examen)* avec *corrigé complet* en fin de livret.
])

#v(4pt)
#outline(title: "Sommaire du Livret (8 Pages)", indent: 1.2em, depth: 1)
#v(4pt)

#memo("Structure typique de l'examen d'Anglais", [
  - *Reading Comprehension* : *True / False (with justification from the text)* + *Open Questions* + *Synonyms / Vocabulary*.
  - *Language / Grammar* : conjuguer les verbes entre parenthèses au bon temps, choisir la bonne forme (`for/since`, comparatifs).
  - *Writing* : rédiger un court paragraphe structuré sur un thème éducatif (ex. lecture précoce, école inclusive, rôle des parents, gestion de classe).
])

// ==================== PAGE 2 : PRESENT SIMPLE VS CONTINUOUS & STATIVE VERBS ====================
#pagebreak()
= Temps du Présent & Verbes d'État (Stative Verbs)

== Present Simple vs. Present Progressive (Continuous)
#table(
  columns: (auto, 1fr, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Critère*], [*Present Simple* (`V` / `V-s`)], [*Present Continuous* (`am/is/are + V-ing`)],
  [*Usage principal*], [Habitudes, routines, faits généraux, vérités permanentes.], [Action en cours *au moment où l'on parle*, ou situation temporaire.],
  [*Mots-clés (Indices)*], [`usually`, `always`, `often`, `every day/morning`, `never`, `sometimes`], [`now`, `at the moment`, `this morning`, `this trimester`, `Look!`, `Listen!`],
  [*Forme affirmative*], [`I/You/We/They work` \ `He/She/It works` *(ne pas oublier `-s` !)*], [`I am working` \ `He/She/It is working` \ `You/We/They are working`],
  [*Négation & Question*], [`don't / doesn't + V` \ `Do / Does + S + V ?`], [`am not / isn't / aren't + V-ing` \ `Am / Is / Are + S + V-ing ?`],
  [*Exemple du TD*], [`Dennis usually drinks coffee...`], [`...but this morning he is drinking tea.`],
)

== Attention aux Verbes d'État (*Stative Verbs*)
D'après le cours (*Early Reading Habits*), certains verbes expriment un *état*, un *sentiment* ou une *activité mentale* : ils ne se mettent *PAS à la forme continue (`-ing`)*, même avec `now` !

#table(
  columns: (auto, 1fr, auto),
  inset: 5.5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Catégorie*], [*Verbes à retenir*], [*Exemple correct*],
  [*Sens*], [`feel`, `smell`, `hear`, `see`, `notice`, `observe`], [`I hear a noise.` *(pas `I am hearing`)*],
  [*Sentiments*], [`love`, `like`, `hate`, `want`, `wish`, `prefer`, `adore`, `care`], [`She wants to read.` *(pas `is wanting`)*],
  [*Activité mentale*], [`know`, `believe`, `understand`, `agree`, `remember`, `mean`, `think` (= croire)], [`I believe you.` *(pas `I am believing`)*],
)

#astuce("Orthographe de V-ing et -s", [
  - Verbe terminé par `-e` muet : on enlève le `e` → `take` → `taking`, `write` → `writing`.
  - Verbe court *Consonne-Voyelle-Consonne* : on double la consonne finale → `sit` → `sitting`, `stop` → `stopping`.
  - À la 3ème personne du singulier (Present Simple) après `-s, -sh, -ch, -x, -o` : ajouter `-es` (`watch` → `watches`, `go` → `goes`).
])

// ==================== PAGE 3 : PAST SIMPLE VS CONTINUOUS & PRESENT PERFECT CONTINUOUS ====================
#pagebreak()
= Temps du Passé & Present Perfect Continuous

== Past Simple vs. Past Continuous
#table(
  columns: (auto, 1fr, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Critère*], [*Past Simple* (`V-ed` ou irrégulier)], [*Past Continuous* (`was / were + V-ing`)],
  [*Usage*], [Action *terminée* dans le passé, suite d'événements, ou action *courte* qui interrompt.], [Action *en cours* à un moment du passé, ou action *longue* en arrière-plan.],
  [*Mots-clés*], [`yesterday`, `last week/year`, `ago`, `in 2010`, `when` (action courte)], [`while`, `all day/evening`, `at 8 p.m. yesterday`, `for hours`],
  [*Forme*], [`S + V-ed` / `didn't + V` / `Did + S + V ?`], [`I/He/She/It was + V-ing` \ `You/We/They were + V-ing`],
  [*Exemple du cours*], [`I fell off a ladder...` *(action brève)*], [`...when I was painting my bedroom.` *(action longue)*],
)

#memo("10 Verbes irréguliers indispensables (Past Simple / Participe Passé V3)", [
  `be → was/were → been` • `go → went → gone` • `fall → fell → fallen` • `read → read → read` • `write → wrote → written` \
  `see → saw → seen` • `take → took → taken` • `leave → left → left` • `teach → taught → taught` • `learn → learnt/learned`
])

== Present Perfect Continuous (`have / has been + V-ing`)
Leçon issue du dossier *Inclusive Education* : il met l'accent sur la *durée* d'une action commencée dans le passé qui *continue encore maintenant* ou vient tout juste de s'arrêter avec un *effet visible au présent*.

#table(
  columns: (auto, 1fr, auto),
  inset: 5.5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Structure*], [*`S + have / has + been + V-ing`*], [*Exemples du cours*],
  [*`for` + durée*], [Indique *combien de temps* (2 hours, 3 years, a long time).], [`They have been studying for hours.`],
  [*`since` + point de départ*], [Indique *depuis quand* (2010, Monday, 9 a.m.).], [`She has been working here since 2010.`],
  [*Effet visible présent*], [Action qui vient de finir mais dont on voit la trace.], [`He is tired because he has been running.`],
)

// ==================== PAGE 4 : PAST PERFECT (SIMPLE & CONTINUOUS) + COMPARATIFS ====================
#pagebreak()
= Past Perfect & Adjectifs Comparatifs

== Past Perfect (`had + V3`) vs. Past Perfect Continuous (`had been + V-ing`)
Leçon issue du dossier *Classroom Management* : on utilise ces deux temps pour montrer qu'une action passée s'est produite *avant une autre action passée* (généralement au *Past Simple*).

#table(
  columns: (auto, 1fr, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Critère*], [*Past Perfect Simple* (`had + V3`)], [*Past Perfect Continuous* (`had been + V-ing`)],
  [*Usage*], [Action *achevée avant* un autre événement passé (ordre chronologique).], [Action *continue / longue* avant un autre événement passé (accent sur la durée/cause).],
  [*Mots-clés*], [`before`, `after`, `by the time`, `already`, `never`], [`for` + durée + passé, `all afternoon`, `because` (cause passée)],
  [*Exemple du cours*], [`By the time we got to the cinema, the movie had already started.`], [`The ground was wet because it had been raining earlier.`],
)

#astuce("Chronologie avec 'before' et 'by the time'", [
  Dans une phrase avec 2 actions passées : *1ère action (la plus ancienne) = Past Perfect* ; *2ème action (la plus récente) = Past Simple*. \
  Ex. : `When we got (2ème) to the station, the train had already left (1ère).`
])

== Les Adjectifs Comparatifs (*Comparative Adjectives*)
Leçon issue du dossier *Parental Involvement* : servent à comparer *deux* personnes, objets ou situations (toujours suivis de *`than`*).

#table(
  columns: (auto, 1fr, auto),
  inset: 5.5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Type d'adjectif*], [*Règle de formation*], [*Exemples*],
  [*Court (1 syllabe)*], [Ajouter *`-er`* + `than`], [`tall → taller than` • `fast → faster than`],
  [*Court en C-V-C*], [Doubler la consonne finale + *`-er`*], [`big → bigger than` • `hot → hotter than`],
  [*Terminé par `-y`*], [Remplacer `-y` par *`-ier`*], [`sunny → sunnier` • `noisy → noisier` • `easy → easier`],
  [*Long (2+ syllabes)*], [*`more` + adjectif + `than`*], [`more interesting than` • `more comfortable than`],
  [*Irréguliers (à savoir)*], [`good → better` • `bad → worse` • `far → farther/further`], [`He is better at math than his brother.`],
)

// ==================== PAGE 5 : MÉMOS VOCABULAIRE & MÉTHODE DE TEXTE ====================
#pagebreak()
= Mémos Vocabulaire des 4 Thèmes & Méthode Examen

== Vocabulaire pédagogique clé (Mémos EN / FR)
#table(
  columns: (auto, 1fr, 1fr),
  inset: 5.5pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Thème du cours*], [*Mots-clés Anglais*], [*Équivalent Français*],
  [*1. Early Reading*], [`literacy`, `reading habits`, `cognitive skills`, `lifelong learning`, `vocabulary`], [alphabétisation, habitudes de lecture, compétences cognitives, apprentissage tout au long de la vie],
  [*2. Inclusive Education*], [`diversity`, `asset`, `equal access`, `differentiated instruction`, `teacher preparedness`, `learning styles`], [diversité, atout, accès égal, pédagogie différenciée, préparation des enseignants, styles d'apprentissage],
  [*3. Parental Involvement*], [`cornerstone`, `self-esteem`, `homework`, `unified support system`, `time constraints`], [pierre angulaire, estime de soi, devoirs, système de soutien unifié, contraintes de temps],
  [*4. Classroom Management*], [`behaviour`, `clear rules`, `positive reinforcement`, `engagement`, `disruptive`, `routine`], [comportement, règles claires, renforcement positif, engagement, perturbateur, routine],
)

== Méthodologie pour réussir l'examen (Reading & Writing)
#memo("Comment répondre aux questions de compréhension (d'après le corrigé du Pr. LAABIDI)", [
  1. *True or False? Justify your answer* :
     - Si c'est *FALSE*, citez la phrase exacte du texte entre guillemets (`¶1: "..."`) et donnez la correction.
     - Attention aux mots absolus comme *`never`*, *`always`*, *`only`* dans les affirmations : ils rendent souvent la phrase fausse ! (Ex. : *"Time constraints are never a barrier"* → *FALSE*).
  2. *Questions ouvertes (`Why...?` / `How...?`)* : reformulez simplement à partir du paragraphe concerné (`Because...`, `By + V-ing...`).
  3. *Find in the text words meaning...* : cherchez un mot de *même catégorie grammaticale* (nom → nom, adjectif → adjectif, verbe → verbe).
])

#memo("Modèle rapide pour un paragraphe d'examen (5 à 7 lignes)", [
  - *Topic sentence (Idée principale)* : `In primary education, [thème] plays a vital role in a child's development.`
  - *2 arguments reliés* : `First, it helps learners... Moreover, it enables teachers and parents to...`
  - *Conclusion* : `Therefore, schools must invest in [thème] to ensure success for all students.`
])

// ==================== PAGE 6 : EXERCICES PROGRESSIFS (NIVEAU 1 & NIVEAU 2) ====================
#pagebreak()
= Exercices Progressifs d'Entraînement (Niveaux 1 & 2)

Faites ces exercices sur une feuille avant de consulter le corrigé en *Page 8*.

== Niveau 1 : Mise en route (Bases & Choix guidés)
*Exercice 1.1 — Choisissez la bonne forme (Present Simple / Continuous / Comparatifs) :*
1. Dennis usually `(drinks / is drinking)` coffee, but this morning he `(drinks / is drinking)` tea.
2. Listen! The pupils `(sing / are singing)` an English song right now.
3. I `(am knowing / know)` the answer to this question. *(Attention aux verbes d'état !)*
4. Today's weather is `(more sunny / sunnier)` than yesterday's.
5. Her presentation is `(more good / better)` than mine, and this problem is `(badder / worse)` than I thought.

*Exercice 1.2 — Complétez avec `for` ou `since` (Present Perfect Continuous) :*
1. She has been teaching in Meknès `__________` 2018.
2. The students have been preparing their presentation `__________` three hours.
3. They have been working on inclusive education `__________` last Monday.

== Niveau 2 : Consolidation (Conjugaison des temps du passé & comparatifs)
*Exercice 2.1 — Mettez les verbes entre parenthèses au `Past Simple` ou `Past Continuous` :*
1. I `__________` (read) a book when my friend `__________` (call) me.
2. While the children `__________` (play) in the yard, the teacher `__________` (prepare) the lesson.
3. Last year, we `__________` (visit) a pioneer primary school in Meknès.

*Exercice 2.2 — Mettez au `Past Perfect` (`had + V3`) ou `Past Perfect Continuous` (`had been + V-ing`) :*
1. When we got to the station, the train `__________` (already / leave).
2. He `__________` (work) at the school for five years before he got promoted.
3. The ground was wet because it `__________` (rain) all morning.
4. They `__________` (not / finish) the exercise by the time the bell rang.

*Exercice 2.3 — Complétez avec la forme comparative correcte :*
1. The city is `__________` (noisy) than the countryside.
2. Inclusive classrooms are often `__________` (challenging) than traditional ones.
3. My house is `__________` (big) than yours.

// ==================== PAGE 7 : EXERCICES NIVEAU 3 (EXAMEN BLANC) ====================
#pagebreak()
= Niveau 3 : Sujet Type Examen (Compréhension, Langue & Rédaction)

== A. Reading Comprehension (Texte court)
#fiche("Texte : Classroom Management & Parental Support", [
  Effective classroom management is essential in primary schools, especially when children are learning a second language. Teachers who establish clear rules and positive routines create a safer and more engaging environment than those who rely solely on strict discipline. Furthermore, when parents actively communicate with teachers, students feel more supported and motivated. However, many teachers report that large class sizes make individual attention more difficult.
])

1. *Are these statements True or False? Justify from the text:*
   - a) Strict discipline is always more effective than clear rules and positive routines. (`True / False`)
   - b) Communication between parents and teachers increases student motivation. (`True / False`)
2. *Answer the following questions:*
   - a) Why are clear rules and positive routines important in primary schools?
   - b) What challenge do many teachers face according to the text?
3. *Find in the text words meaning:* a) *important / necessary* = `__________` ; b) *motivated / involved* = `__________`.

== B. Language (Synthèse des 5 leçons du semestre)
*Put the verbs in brackets into the correct tense (Present Simple/Cont., Past Simple/Cont., Present Perfect Cont., Past Perfect):*
1. Every morning, Jane `__________` (take) the bus to school, but today she `__________` (walk).
2. I can't talk right now because I `__________` (prepare) my exam.
3. The teacher `__________` (explain) the rule for twenty minutes, and the students understand it now.
4. By the time the inspector arrived, the pupils `__________` (complete) their group work.
5. She `__________` (not / like) noisy classrooms.

== C. Writing (5–6 lignes)
*Topic:* In 5 to 6 sentences, explain *why parental involvement or inclusive education is important in primary schools*. (Utilisez au moins un comparatif et deux connecteurs logiques : `First`, `Moreover`, `Therefore`).

// ==================== PAGE 8 : CORRIGÉ COMPLET DES EXERCICES ====================
#pagebreak()
= Corrigé Complet des Exercices (Pages 6 & 7)

#corrige("Corrigé Niveau 1 (Page 6)", [
  - *Ex. 1.1 :* 1. `drinks` / `is drinking` • 2. `are singing` • 3. `know` *(verbe d'état)* • 4. `sunnier` • 5. `better` / `worse`.
  - *Ex. 1.2 :* 1. `since` (point de départ : 2018) • 2. `for` (durée : 3 hours) • 3. `since` (point de départ : last Monday).
])

#corrige("Corrigé Niveau 2 (Page 6)", [
  - *Ex. 2.1 (Past Simple / Cont.) :* 1. `was reading` / `called` • 2. `were playing` / `was preparing` (ou `prepared`) • 3. `visited`.
  - *Ex. 2.2 (Past Perfect / Cont.) :* 1. `had already left` • 2. `had been working` • 3. `had been raining` • 4. `had not finished` (`hadn't finished`).
  - *Ex. 2.3 (Comparatifs) :* 1. `noisier` • 2. `more challenging` • 3. `bigger`.
])

#corrige("Corrigé Niveau 3 : Sujet Type Examen (Page 7)", [
  *A. Reading Comprehension :*
  1. a) *FALSE* — *"Teachers who establish clear rules and positive routines create a safer and more engaging environment than those who rely solely on strict discipline."* \
     b) *TRUE* — *"when parents actively communicate with teachers, students feel more supported and motivated."*
  2. a) Because they create a safer and more engaging learning environment. \
     b) Large class sizes make individual attention more difficult.
  3. a) `essential` • b) `engaging` (ou `motivated`).

  *B. Language :*
  1. `takes` / `is walking` • 2. `am preparing` • 3. `has been explaining` • 4. `had completed` • 5. `does not like` (`doesn't like` — verbe d'état).

  *C. Exemple de rédaction modèle (Writing) :* \
  _Inclusive education is a cornerstone of modern primary schools. First, it gives all children equal access to learning, regardless of their differences. Moreover, an inclusive classroom is often richer and more collaborative than a standardized one because diversity is treated as an asset. Therefore, schools should train teachers in differentiated instruction to help every learner succeed._
])

#v(4pt)
#memo("Récapitulatif Express des Temps avant l'Examen", [
  - *Présent :* `V / V-s` (habitude) vs `am/is/are + V-ing` (maintenant) — *Stative verbs = jamais `-ing`* !
  - *Passé :* `V-ed / irrégulier` (action finie) vs `was/were + V-ing` (en cours dans le passé).
  - *Durée jusqu'au présent :* `have/has been + V-ing` (`for` / `since`).
  - *Passé avant un autre passé :* `had + V3` (action achevée) ou `had been + V-ing` (durée/cause).
  - *Comparatif :* `-er than` (court) / `more ... than` (long) / `better`, `worse`, `farther`.
])
