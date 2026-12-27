// TD 2 : Instructions de base, Variables & Booléens — Sujet (Page 1) & Solutions Détaillées (Page 2)
// Master PINEP (ENS Meknès) — Semestre 1 — Édition Impression Noir & Blanc (2 pages)

#set document(
  title: "TD 2 Python : Énoncé & Solutions Détaillées (2 Pages)",
  author: "Master PINEP - ENS Meknès",
)

#set page(
  paper: "a4",
  margin: (top: 1.35cm, bottom: 1.35cm, left: 1.4cm, right: 1.4cm),
  footer: context {
    set text(size: 8pt, fill: rgb("#475569"))
    line(length: 100%, stroke: 0.4pt + rgb("#94a3b8"))
    v(2pt)
    grid(
      columns: (1fr, 1fr),
      align(left)[Master PINEP (ENS Meknès) — Algorithmique & Python (S1)],
      align(right)[Page #counter(page).display("1 / 1", both: true)],
    )
  },
)

#set text(
  font: ("Segoe UI", "Calibri", "Arial"),
  size: 9.4pt,
  fill: rgb("#000000"),
  lang: "fr",
)

#set raw(theme: none)
#set par(justify: true, leading: 0.55em)

#let primary = rgb("#000000")
#let border-col = rgb("#333333")

#let exo_box(titre, corps) = block(
  width: 100%,
  fill: white,
  stroke: (left: 3pt + primary, rest: 0.5pt + border-col),
  inset: (x: 8pt, y: 6pt),
  radius: 2pt,
  breakable: false,
  [
    #text(weight: "bold", fill: primary, size: 9.6pt, titre) \
    #corps
  ],
)

#show raw.where(block: true): it => block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + primary, rest: 0.4pt + border-col),
  inset: 5pt,
  radius: 2pt,
  breakable: false,
  text(font: ("Consolas", "Courier New"), size: 7.7pt, fill: rgb("#000000"), it),
)

#show raw.where(block: false): it => box(
  fill: rgb("#f1f5f9"),
  stroke: 0.3pt + rgb("#cbd5e1"),
  inset: (x: 2.5pt, y: 0.5pt),
  radius: 2pt,
  text(font: ("Consolas", "Courier New"), size: 8.2pt, fill: rgb("#000000"), it),
)

// ==================== PAGE 1 : ÉNONCÉ DU TD 2 ====================
#block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 4.5pt + primary, rest: 0.8pt + primary),
  inset: 10pt,
  radius: 3pt,
  [
    #grid(
      columns: (1fr, auto),
      align(left)[
        #text(size: 8pt, weight: "bold", fill: rgb("#334155"))[MASTER PÉDAGOGIE INNOVANTE DE L'ENSEIGNEMENT PRIMAIRE (S1)] \
        #text(size: 14pt, weight: "bold", fill: primary)[TD 2 : Instructions de Base, Variables & Booléens]
      ],
      align(right)[
        #text(size: 8.5pt, weight: "bold")[Algorithmique & Python] \
        #text(size: 8pt, fill: rgb("#475569"))[Pr. K. BENMOUSSA / Pr. A. CHADLI]
      ],
    )
  ],
)

#v(6pt)

#exo_box("Exercice 1 : Opérateurs logiques (Booléens)", [
  1) Si `p` est `True` et `q` est `False`, quelle est la valeur de `p and q` ? \
  2) Si `r` est `True`, quelle est la valeur de `not r` ? \
  3) Si `x = 5` et `y = 10`, quelle est la valeur de `x > y or y < 15` ?
])

#v(4pt)
#exo_box("Exercice 2 : Mineur ou majeur", [
  Écrire un programme en Python qui demande l'âge de l'utilisateur (un nombre entier) puis affiche si l'utilisateur est mineur ou majeur.
])

#v(4pt)
#exo_box("Exercice 3 : Minimum de deux entiers", [
  Écrire un programme en Python qui demande deux nombres entiers et affiche le plus petit.
])

#v(4pt)
#exo_box("Exercice 4 : Calcul des frais de port", [
  Sur un site internet, si la commande est inférieure à `100 €`, il y a `10 €` de frais de port. Sinon les frais de port sont offerts. Écrire un programme en Python qui demande le montant de la commande (nombre décimal) et affiche le prix total à payer.
])

#v(4pt)
#exo_box("Exercice 5 : Divisibilité et parité", [
  Écrire un programme en Python pour savoir : \
  *A.* Si un nombre entier est divisible par `6`. \
  *B.* Si un nombre entier est pair ou impair.
])

#v(4pt)
#exo_box("Exercice 6 : Signe du produit sans ou avec multiplication", [
  Écrire un programme Python qui demande deux nombres `m` et `n` à l'utilisateur et l'informe ensuite si le produit de ces deux nombres est positif, négatif ou nul. \
  *A.* Écrire le programme *en calculant* le produit des deux nombres. \
  *B.* Écrire le programme *sans calculer* le produit des deux nombres.
])

#v(4pt)
#exo_box("Exercice 7 : Moyenne de 5 notes et mention", [
  Écrire un programme Python qui demande `5` notes, calcule la moyenne et attribue la mention correspondante :
  #grid(
    columns: (1fr, 1fr),
    inset: (top: 3pt),
    [
      • Si `moyenne >= 16` → *"Très bien"* \
      • Si `moyenne >= 14` → *"Bien"* \
      • Si `moyenne >= 12` → *"Assez bien"*
    ],
    [
      • Si `moyenne >= 10` → *"Passable"* \
      • Si `moyenne >= 8` → *"Admis oral du deuxième groupe"* \
      • Sinon → *"Recalé"*
    ],
  )
])

// ==================== PAGE 2 : SOLUTIONS DÉTAILLÉES ====================
#pagebreak()
#block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 4.5pt + primary, rest: 0.8pt + primary),
  inset: (x: 10pt, y: 7pt),
  radius: 3pt,
  [
    #text(size: 13pt, weight: "bold", fill: primary)[Solutions Détaillées du TD 2 (Instructions de Base)]
  ],
)

#v(5pt)
#set text(size: 8.3pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
    #exo_box("Exercice 1 : Valeurs logiques", [
      1) `p and q` → *`False`* _(avec `and`, il faut deux `True`)_. \
      2) `not r` → *`False`* _(`not` inverse le booléen)_. \
      3) `x > y or y < 15` → *`True`* _(`5 > 10` est `False`, mais `10 < 15` est `True` ; avec `or`, un seul `True` suffit)_.
    ])
    #v(4pt)
    #exo_box("Exercice 2 : Mineur ou majeur", [
      ```python
      age = int(input("Entrez votre age : "))
      if age < 18:
          print("Vous etes mineur")
      else:
          print("Vous etes majeur")
      ```
      _Note : `int(...)` convertit la saisie texte en entier._
    ])
    #v(4pt)
    #exo_box("Exercice 3 : Le plus petit de deux entiers", [
      ```python
      a = int(input("Premier nombre : "))
      b = int(input("Deuxieme nombre : "))
      if a < b:
          print("Le plus petit est", a)
      else:
          print("Le plus petit est", b)
      ```
      _Si `a == b`, le bloc `else` affiche `b`, ce qui est correct._
    ])
    #v(4pt)
    #exo_box("Exercice 4 : Frais de port", [
      ```python
      montant = float(input("Montant (EUR) : "))
      if montant < 100:
          total = montant + 10
      else:
          total = montant
      print("Total a payer :", total, "EUR")
      ```
      _Note : `float(...)` permet les nombres décimaux._
    ])
    #v(4pt)
    #exo_box("Exercice 5 : Divisibilité par 6 & Parité", [
      ```python
      n = int(input("Entrez un entier : "))
      # A. Divisible par 6 (reste nul modulo 6)
      if n % 6 == 0:
          print(n, "est divisible par 6")
      else:
          print(n, "n'est pas divisible par 6")
      # B. Pair ou impair (reste nul modulo 2)
      if n % 2 == 0:
          print(n, "est pair")
      else:
          print(n, "est impair")
      ```
    ])
  ],
  [
    #exo_box("Exercice 6A : Signe AVEC calcul du produit", [
      ```python
      m = float(input("m = "))
      n = float(input("n = "))
      p = m * n
      if p > 0:
          print("Le produit est positif")
      elif p < 0:
          print("Le produit est negatif")
      else:
          print("Le produit est nul")
      ```
    ])
    #v(4pt)
    #exo_box("Exercice 6B : Signe SANS calcul du produit", [
      ```python
      m = float(input("m = "))
      n = float(input("n = "))
      if m == 0 or n == 0:
          print("Le produit est nul")
      elif (m > 0 and n > 0) or (m < 0 and n < 0):
          print("Le produit est positif")
      else:
          print("Le produit est negatif")
      ```
      _Même signe → positif ; signes opposés → négatif ; un facteur nul → nul._
    ])
    #v(4pt)
    #exo_box("Exercice 7 : Moyenne de 5 notes & Mention", [
      ```python
      somme = 0
      for i in range(5):
          note = float(input("Note " + str(i+1) + " : "))
          somme = somme + note
      moy = somme / 5
      print("Moyenne :", moy)
      if moy >= 16:
          print("Mention : Tres bien")
      elif moy >= 14:
          print("Mention : Bien")
      elif moy >= 12:
          print("Mention : Assez bien")
      elif moy >= 10:
          print("Mention : Passable")
      elif moy >= 8:
          print("Admis oral du deuxieme groupe")
      else:
          print("Recale")
      ```
      _On teste toujours de la plus grande valeur (`16`) à la plus petite (`8`) : la première condition vraie est exécutée._
    ])
  ],
)
