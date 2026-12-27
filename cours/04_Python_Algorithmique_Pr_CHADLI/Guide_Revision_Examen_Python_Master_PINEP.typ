// Guide de Révision & Entraînement Examen — Python, NumPy, Matplotlib & SciPy
// Master PINEP (ENS Meknès) — Semestre 1 — Édition structurée en 10 pages

#set document(
  title: "Guide de Révision Examen : Algorithmique & Python",
  author: "Master PINEP - ENS Meknès",
)

#set page(
  paper: "a4",
  margin: (top: 1.55cm, bottom: 1.55cm, left: 1.55cm, right: 1.55cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#64748b"))
      #grid(
        columns: (1fr, 1fr),
        align(left)[Master PINEP — ENS Meknès (S1)],
        align(right)[Guide de Révision Python, NumPy & Examen 2024-2025],
      )
      #line(length: 100%, stroke: 0.4pt + rgb("#cbd5e1"))
    ]
  },
  footer: context {
    set text(size: 8.5pt, fill: rgb("#64748b"))
    line(length: 100%, stroke: 0.4pt + rgb("#cbd5e1"))
    v(3pt)
    grid(
      columns: (1fr, 1fr),
      align(left)[Module M104 — Pr. Adil CHADLI],
      align(right)[Page #counter(page).display("1 / 1", both: true)],
    )
  },
)

#set text(
  font: ("Segoe UI", "Calibri", "Arial"),
  size: 9.2pt,
  fill: rgb("#000000"),
  lang: "fr",
)

#set raw(theme: none)
#set par(justify: true, leading: 0.6em)
#set heading(numbering: "1.1.")

// Palette haute lisibilité pour impression Noir & Blanc (zéro gaspillage d'encre)
#let primary = rgb("#000000")
#let indigo = rgb("#111111")
#let accent = rgb("#222222")
#let slate-bg = rgb("#ffffff")
#let border-col = rgb("#333333")
#let ok-bg = rgb("#ffffff")
#let ok-border = rgb("#000000")
#let warn-bg = rgb("#ffffff")
#let warn-border = rgb("#000000")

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

#show raw.where(block: true): it => block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2.5pt + primary, rest: 0.5pt + border-col),
  inset: 7pt,
  radius: 2pt,
  breakable: false,
  text(font: ("Consolas", "Courier New"), size: 8.6pt, fill: rgb("#000000"), it),
)

#show raw.where(block: false): it => box(
  fill: rgb("#f1f5f9"),
  stroke: 0.3pt + rgb("#cbd5e1"),
  inset: (x: 2.5pt, y: 1pt),
  radius: 2pt,
  text(font: ("Consolas", "Courier New"), size: 8.6pt, fill: rgb("#000000"), it),
)

#let astuce(titre, corps) = block(
  width: 100%,
  fill: warn-bg,
  stroke: (left: 3.5pt + warn-border, rest: 0.6pt + border-col),
  inset: 7.5pt,
  radius: 2pt,
  breakable: false,
  [
    #text(weight: "bold", fill: primary, [⚠ #titre]) \
    #corps
  ],
)

#let corrige(titre, corps) = block(
  width: 100%,
  fill: ok-bg,
  stroke: (left: 3.5pt + ok-border, rest: 0.6pt + border-col),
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

// Bloc côte-à-côte optimisé Noir & Blanc : Code Python à gauche | Sortie Console (print) à droite
#let code_sortie(code, sortie) = grid(
  columns: (1.45fr, 1fr),
  gutter: 8pt,
  code,
  block(
    width: 100%,
    fill: white,
    stroke: (dash: "dashed", paint: primary, thickness: 0.8pt),
    inset: 0pt,
    radius: 2pt,
    breakable: false,
    [
      #block(
        width: 100%,
        fill: rgb("#e2e8f0"),
        stroke: (bottom: 0.6pt + primary),
        inset: (x: 7pt, y: 4pt),
        text(fill: primary, size: 7.5pt, weight: "bold")[▶ SORTIE CONSOLE (print)],
      )
      #block(
        width: 100%,
        inset: (x: 7pt, y: 6pt),
        text(font: ("Consolas", "Courier New"), size: 8.6pt, weight: "bold", fill: rgb("#000000"), sortie),
      )
    ],
  ),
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
    #text(fill: primary, size: 16.5pt, weight: "bold")[Guide Complet de Révision : Algorithmique & Python]
    #v(4pt)
    #text(fill: indigo, size: 9.8pt)[
      Master Pédagogie Innovante de l'Enseignement Primaire (M-PINEP) — Semestre 1 \
      Cours reformulé pour débutants • Types d'erreurs • Annales 2024-2025 • Quiz & Fiche Mémo
    ]
  ],
)

#v(5pt)

#fiche("Pourquoi ce guide et comment l'utiliser ?", [
  Les 100 diapositives du cours contiennent l'essentiel du programme mais manquent de progression pédagogique pour les débutants. Ce document de *10 pages* reformule tout de manière claire et cible exactement les *3 compétences évaluées à l'examen 2024-2025* :
  1. *Tracer un programme Python à la main* : prévoir l'affichage exact (`if/else`, `for`, `range`, listes, chaînes) et repérer les erreurs.
  2. *Manipuler NumPy* : créer un tableau 1D, le redimensionner en matrice (`reshape`) et filtrer par condition (`M % 5 == 0`).
  3. *Tracer avec Matplotlib & résoudre une EDO avec SciPy (`odeint`)* : maîtriser le modèle en 5 étapes.
])

#v(4pt)
#outline(title: "Sommaire du Guide (10 Pages)", indent: 1.2em, depth: 1)
#v(4pt)

#fiche("Méthode de révision recommandée (en 4 étapes)", [
  - *Étape 1 (Pages 2–7)* : Lire chaque fiche de cours, les sorties `print()` à droite et les *types d'erreurs Python*.
  - *Étape 2 (Pages 8–9)* : Refaire sur feuille l'intégralité du *Sujet Type Examen 2024-2025* avant de lire le corrigé.
  - *Étape 3 (Page 9)* : Passer le *Quiz Chrono (15 min)* pour vérifier vos réflexes sur les pièges classiques.
  - *Étape 4 (Page 10)* : Vérifier vos réponses et relire la *Fiche Mémo Ultime* la veille de l'épreuve.
])

// ==================== PAGE 2 : BASES, VARIABLES & OPÉRATEURS ====================
#pagebreak()
= Les Bases Indispensables : Variables, Types & Opérateurs

== Qu'est-ce qu'un algorithme et une variable ?
Un *algorithme* est une suite finie et ordonnée d'instructions permettant de résoudre un problème à partir de données d'entrée pour obtenir un résultat en sortie. Un *programme* est la traduction de cet algorithme en langage Python.

Une *variable* est une case mémoire portant un nom (identifiant) qui stocke une valeur. En Python, le type est déterminé automatiquement lors de l'affectation :

#table(
  columns: (auto, auto, 1fr, auto),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#e0e7ff") } else { white },
  [*Type*], [*Nom complet*], [*Utilisation*], [*Exemple*],
  [`int`], [Entier], [Nombres entiers positifs ou négatifs], [`age = 24`],
  [`float`], [Flottant], [Nombres décimaux (avec un point `.`)], [`moyenne = 14.75`],
  [`str`], [Chaîne (`string`)], [Texte entouré de guillemets `'...'` ou `"..."`], [`nom = "Hassan"`],
  [`bool`], [Booléen], [Valeur logique : uniquement `True` ou `False`], [`valide = True`],
)

== Affectation multiple, lecture (`input`) et affichage (`print`)
En Python (et très souvent dans les sujets du Pr. Chadli), on peut affecter plusieurs variables sur une seule ligne :
#code_sortie(
  ```python
  a, b = 2, 4
  s, c = "hello", 0
  print(a, b, s)
  print("c =", c)
  ```,
  [
    2 4 hello \
    c = 0
  ],
)

== Opérateurs arithmétiques et comparaisons
#table(
  columns: (auto, 1fr, auto, auto),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#e0e7ff") } else { white },
  [*Opérateur*], [*Signification*], [*Exemple*], [*Résultat*],
  [`+`, `-`, `*`], [Addition, soustraction, multiplication], [`3 * 4`], [`12`],
  [`/`], [Division décimale (renvoie toujours un `float`)], [`7 / 2`], [`3.5`],
  [`//`], [Division entière (quotient sans virgule)], [`7 // 2`], [`3`],
  [`%`], [Modulo : *reste* de la division entière], [`17 % 5`], [`2`],
  [`**`], [Puissance], [`2 ** 3`], [`8`],
  [`==`, `!=`], [Égalité (`==`) et différence (`!=`)], [`5 == 5`], [`True`],
)

#astuce("Les 3 pièges classiques à l'examen", [
  1. *`=` vs `==`* : `a = 5` *range* `5` dans `a` ; `a == 5` *teste* si `a` vaut `5`.
  2. *`input()` renvoie toujours du texte (`str`)* : pour calculer avec un nombre saisi au clavier, il faut écrire `n = int(input("n = "))` ou `x = float(input("x = "))`.
  3. *Test de divisibilité avec `%`* : `n % 2 == 0` teste si `n` est *pair* ; `n % 5 == 0` teste si `n` est *divisible par 5*.
])

// ==================== PAGE 3 : CONDITIONS & BOUCLES ====================
#pagebreak()
= Conditions (if / elif / else) & Boucles (for, while)

== Les instructions conditionnelles
Une condition permet d'exécuter un bloc d'instructions uniquement si un test est vrai. En Python, *l'indentation (4 espaces)* est obligatoire : tout ce qui est décalé à droite appartient au bloc ; dès qu'on revient à la marge, on est sorti du `if / else`.

#code_sortie(
  ```python
  note = 12
  if note >= 16:
      print("Très bien")
  elif note >= 10:
      print("Validé")
  else:
      print("Rattrapage")
  print("Fin du test")
  ```,
  [
    Validé \
    Fin du test
  ],
)

== La boucle `for` et la fonction `range()`
La boucle `for` répète un traitement soit un certain nombre de fois avec `range()`, soit pour chaque élément d'une chaîne ou d'une liste.

#table(
  columns: (auto, 1fr, auto),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#e0e7ff") } else { white },
  [*Syntaxe*], [*Règle à retenir*], [*Valeurs générées*],
  [`range(5)`], [Commence à `0`, s'arrête à `5 - 1` (*borne finale exclue*)], [`0, 1, 2, 3, 4`],
  [`range(2, 6)`], [De `2` inclus à `6` *exclu*], [`2, 3, 4, 5`],
  [`range(2, 8, 2)`], [De `2` inclus à `8` *exclu*, par pas de `2`], [`2, 4, 6`],
  [`for v in "hi":`], [Parcourt chaque caractère de la chaîne], [`'h'` puis `'i'`],
)

== La boucle `while` (Tant que)
On utilise `while` quand on ne connaît pas d'avance le nombre de répétitions : la boucle continue *tant que* la condition reste vraie.
#code_sortie(
  ```python
  i = 1
  while i <= 3:
      print(i)
      i = i + 1   # Évite la boucle infinie
  ```,
  [
    1 \
    2 \
    3
  ],
)

#corrige("Méthode infaillible pour tracer une boucle à l'examen", [
  #code_sortie(
    ```python
    s, c = "master", 0
    for var in s:
        if var in "aeiou":
            c = c + 1
    print(c)
    ```,
    [2 #text(size: 7.8pt, weight: "regular")[(voyelles : 'a', 'e')]],
  )
])

// ==================== PAGE 4 : LISTES, DICTIONNAIRES & FONCTIONS ====================
#pagebreak()
= Listes, Dictionnaires & Fonctions

== Les listes (`list`) : indices, découpage et parcours
Une liste regroupe plusieurs valeurs ordonnées entre crochets `[...]`. *Le premier élément porte toujours l'indice `0`.*

#code_sortie(
  ```python
  L = ["laptop", "ipad", "iphone", "tablette"]
  print(len(L))
  print(L[0], "|", L[-1])
  print(L[1:3])
  ```,
  [
    4 \
    laptop | tablette \
    ['ipad', 'iphone']
  ],
)

*Modèle classique à connaître (somme dans une liste) :*
#code_sortie(
  ```python
  notes = [12, 14, 9, 15]
  S = 0
  for x in notes:
      S = S + x
  print("Somme =", S, "Moy =", S / len(notes))
  ```,
  [Somme = 50 Moy = 12.5],
)

== Les dictionnaires (`dict`) en bref
Un dictionnaire associe des *clés* à des *valeurs* entre accolades `{...}` :
```python
etudiant = {"nom": "Alami", "note": 15}
print(etudiant["nom"])     # Affiche "Alami"
etudiant["note"] = 16      # Modifie la valeur associée à "note"
```

== Définir et appeler une fonction (`def` et `return`)
Une fonction isole un calcul réutilisable. Le mot-clé `return` renvoie le résultat au programme appelant (contrairement à `print`, qui ne fait qu'afficher à l'écran).

```python
def aire_rectangle(longueur, largeur):
    return longueur * largeur

resultat = aire_rectangle(5, 3)   # resultat reçoit 15
print(resultat)
```

#corrige("Exemple corrigé : fonction + condition sur une liste", [
  Écrire une fonction `compter_admis(L)` qui renvoie le nombre de notes `>= 10` dans une liste `L`.
  #code_sortie(
    ```python
    def compter_admis(L):
        compteur = 0
        for note in L:
            if note >= 10:
                compteur = compteur + 1
        return compteur

    print(compter_admis([8, 12, 15, 9, 10]))
    ```,
    [3],
  )
])

// ==================== PAGE 5 : MODULE NUMPY ====================
#pagebreak()
= Module NumPy : Tableaux, Matrices & Filtrage

`NumPy` est la bibliothèque standard en Python pour manipuler des vecteurs (1D) et des matrices (2D). On l'importe systématiquement sous l'alias `np` :
```python
import numpy as np
```

== Créer un tableau 1D et le transformer en matrice 2D
- `T = np.array([10, 14, 18, 22, 26, 30])` crée un tableau 1D de 6 éléments.
- `T = np.arange(10, 31, 4)` génère le même tableau automatiquement (début `10`, fin `31` exclue, pas `4`).
- `M = T.reshape(2, 3)` réorganise les 6 éléments en *2 lignes et 3 colonnes* :
  $ M = mat(10, 14, 18; 22, 26, 30) $

== Indexation, filtrage conditionnel et fonctions statistiques
#table(
  columns: (auto, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#e0e7ff") } else { white },
  [*Instruction NumPy*], [*Rôle et résultat sur la matrice `M` ci-dessus*],
  [`M.shape`], [Renvoie les dimensions `(lignes, colonnes)` → `(2, 3)`],
  [`M[0, 2]`], [Élément ligne `0`, colonne `2` → `18`],
  [`M[1, :]`], [Toute la ligne `1` → `[22 26 30]`],
  [`M[:, 0]`], [Toute la colonne `0` → `[10 22]`],
  [`M[M % 5 == 0]`], [Filtre uniquement les éléments divisibles par `5` → `[10 30]`],
  [`M * 2`], [Multiplie *chaque* élément par `2` (calcul vectoriel sans boucle)],
  [`np.sum(M)` / `np.mean(M)`], [Somme (`120`) / Moyenne (`20.0`) de tous les éléments],
  [`np.max(M)` / `np.min(M)`], [Maximum (`30`) / Minimum (`10`)],
  [`np.linspace(0, 1, 5)`], [5 valeurs régulièrement espacées de `0` à `1` inclus],
  [`np.zeros((2, 3))`], [Matrice $2 times 3$ remplie de `0.0`],
)

#corrige("Exemple corrigé NumPy complet", [
  Créer une matrice $3 times 3$ contenant les entiers de `1` à `9`, puis afficher les éléments pairs et la somme par colonne :
  #code_sortie(
    ```python
    import numpy as np
    A = np.arange(1, 10).reshape(3, 3)
    print(A)
    print("Pairs :", A[A % 2 == 0])
    print("Somme col :", np.sum(A, axis=0))
    ```,
    [
      [[1 2 3] \
      \ [4 5 6] \
      \ [7 8 9]] \
      Pairs : [2 4 6 8] \
      Somme col : [12 15 18]
    ],
  )
])

// ==================== PAGE 6 : MATPLOTLIB & SCIPY ODEINT ====================
#pagebreak()
= Graphiques Matplotlib & Équations Différentielles (odeint)

== Tracer des graphiques avec `matplotlib.pyplot`
On importe le module de tracé sous l'alias `plt`. Voici les 3 types de graphiques vus en cours :

```python
import matplotlib.pyplot as plt

# 1. Courbe continue (ex. deux courbes comparées)
plt.plot(x, y1, label="courbe 1", color="green", marker="o")
plt.plot(x, y2, label="courbe 2", color="red", linestyle="dashed")

# 2. Diagramme en bâtons / 3. Nuage de points
# plt.bar(jours, presents, color="orange")
# plt.scatter(maths, physique, color="blue", marker="*")

plt.xlabel("Axe X")
plt.ylabel("Axe Y")
plt.title("Titre du graphique")
plt.legend()       # Indispensable pour afficher les labels
plt.show()         # Affiche le graphique à l'écran
```

== Résoudre une équation différentielle avec `scipy.integrate.odeint`
Pour résoudre numériquement une équation différentielle du 1er ordre $x'(t) = f(x, t)$ avec condition initiale $x(t_0) = x_0$, le programme suit toujours *exactement la même structure en 5 étapes* :

```python
import numpy as np
from scipy.integrate import odeint
import matplotlib.pyplot as plt

# Étape 1 : Définir la fonction dérivée x' = f(x, t)
def deriv(x, t):
    return x * t              # Exemple de l'examen : x' = x * t

# Étape 2 : Créer le vecteur temps t avec linspace(t0, tmax, npoints)
t = np.linspace(0, 1.1, 1000)

# Étape 3 : Fixer la condition initiale x(t=0) = 1
x0 = 1

# Étape 4 : Calculer la solution numérique
x = odeint(deriv, x0, t)

# Étape 5 : Tracer la solution x(t)
plt.plot(t, x)
plt.show()
```

#astuce("Règle d'or pour l'examen sur odeint", [
  1. Dans `def deriv(x, t):`, *`x` est toujours en 1ère position et `t` en 2ème position*.
  2. Dans `odeint(deriv, x0, t)`, l'ordre est toujours : *(fonction, condition initiale, vecteur temps)*.
])

// ==================== PAGE 7 : TYPES D'ERREURS EN PYTHON ====================
#pagebreak()
= Les Types d'Erreurs en Python (avec Exemples Corrigés)

Savoir identifier une erreur Python permet de *déboguer rapidement en TP* et d'*éviter les fautes de syntaxe sur copie à l'examen*.

#table(
  columns: (auto, 1fr, 1fr),
  inset: 5pt,
  fill: (_, row) => if row == 0 { rgb("#e0e7ff") } else { white },
  [*Type d'erreur*], [*Cause & Exemple 1 (Fautif → Corrigé)*], [*Exemple 2 (Fautif → Corrigé)*],
  [`SyntaxError` \ _(Syntaxe)_], [
    Oubli de `:` après `if`, `for`, `def` ou parenthèse non fermée. \
    `if x > 5` → `if x > 5:`
  ], [
    Symbole `=` au lieu de `==` dans une condition, ou guillemet manquant. \
    `print("Bonjour)` → `print("Bonjour")`
  ],
  [`IndentationError` \ _(Indentation)_], [
    Oubli des 4 espaces après `if`, `for`, `else`, `def`. \
    `for i in range(3):` \ `print(i)` → `    print(i)`
  ], [
    Espace en trop au début d'une ligne normale hors bloc. \
    `  a = 5` → `a = 5`
  ],
  [`NameError` \ _(Nom inconnu)_], [
    Variable utilisée avant d'être créée (ou faute de majuscule). \
    `print(Age)` si `age = 20` → `print(age)`
  ], [
    Oubli d'importer un module (`np`, `plt`) avant de l'utiliser. \
    `np.array([1, 2])` → ajouter `import numpy as np`
  ],
  [`TypeError` \ _(Type incompatible)_], [
    Mélange texte (`str`) et nombre (`int`) avec `+`. \
    `"Note : " + 15` → `"Note : " + str(15)`
  ], [
    Utiliser `input()` (qui renvoie `str`) dans un calcul sans `int()`. \
    `x = input(); x + 1` → `x = int(input()); x + 1`
  ],
  [`ValueError` \ _(Valeur invalide)_], [
    Convertir un texte non numérique en entier avec `int()`. \
    `int("bonjour")` → `int("12")`
  ], [
    `reshape()` avec un nombre d'éléments incompatible. \
    `np.arange(6).reshape(2, 4)` → `.reshape(2, 3)`
  ],
  [`IndexError` \ _(Indice hors limite)_], [
    Accéder à un indice inexistant dans une liste `L`. \
    `L = [10, 20]; L[2]` → `L[1]` (indices `0` et `1`)
  ], [
    Même erreur sur une chaîne de caractères `s`. \
    `s = "abc"; s[3]` → `s[2]` (dernier = `'c'`)
  ],
  [`KeyError` \ _(Clé absente)_], [
    Chercher une clé inexistante dans un dictionnaire `dict`. \
    `d = {"a": 1}; d["b"]` → `d.get("b")` ou `d["a"]`
  ], [
    Erreur de majuscule/minuscule sur une clé. \
    `d["Nom"]` alors que la clé est `"nom"` → `d["nom"]`
  ],
  [`ZeroDivisionError` \ _(Division par 0)_], [
    Diviser un nombre par `0` (avec `/`, `//` ou `%`). \
    `10 / 0` → vérifier `if d != 0:` avant de diviser
  ], [
    Calculer la moyenne d'une liste vide `L = []`. \
    `sum(L) / len(L)` → vérifier `if len(L) > 0:`
  ],
)

#astuce("Conseil pratique pour le jour de l'examen", [
  Sur copie, vérifiez systématiquement : *1)* les deux-points `:` à la fin des `if / else / for / def`, *2)* l'*indentation* claire de vos blocs, et *3)* les *indices de listes* qui commencent toujours à `0`.
])

// ==================== PAGE 8 : EXAMEN 2024-2025 (EXERCICE 1) ====================
#pagebreak()
= Sujet Type Examen 2024-2025 : Exercice 1 (Corrigé)

*Énoncé :* Quels affichages produiront les 8 blocs d'instructions suivants ?

#table(
  columns: (1fr, 1fr),
  inset: 7pt,
  [*Bloc 1* \ ```python
  a = 2
  b = 4
  if b > 10:
      b = a * b
      a = b
  c = a + b
  print(a, b, c)
  ```],
  [*Bloc 2* \ ```python
  a, b = 2, 4
  if b > 10:
      b = a * b
  else:
      a = b
  c = a + b
  print(a, b, c)
  ```],
  [*Bloc 3* \ ```python
  for n in range(5):
      print(n)
  ```],
  [*Bloc 4* \ ```python
  for n in range(2, 8, 2):
      print(n)
  ```],
  [*Bloc 5* \ ```python
  for n in range(10):
      if n % 4 == 0:
          print(n)
  ```],
  [*Bloc 6* \ ```python
  s, c = 'hello', 0
  for var in s:
      if var in "aeiou":
          c = c + 1
  print(c)
  ```],
  [*Bloc 7* \ ```python
  L = ["laptop", "ipad", "iphone", "tablette"]
  n = len(L)
  print(n, L[1])
  ```],
  [*Bloc 8* \ ```python
  L = [1, 2, 3, 4]
  S = 0
  for x in L:
      S = S + x
  print(S)
  ```],
)

#corrige("Correction détaillée ligne par ligne (Exercice 1)", [
  1. *Bloc 1 :* `b = 4`, donc `b > 10` est *Faux*. On ignore le bloc `if`. `c = 2 + 4 = 6`. → *`2 4 6`*
  2. *Bloc 2 :* `b > 10` est *Faux*, donc on exécute `else` : `a = b = 4`. Puis `c = 4 + 4 = 8`. → *`4 4 8`*
  3. *Bloc 3 :* `range(5)` génère `0, 1, 2, 3, 4` → affiche *`0`*, *`1`*, *`2`*, *`3`*, *`4`* (un par ligne).
  4. *Bloc 4 :* `range(2, 8, 2)` part de `2`, pas de `2`, s'arrête avant `8` → affiche *`2`*, *`4`*, *`6`*.
  5. *Bloc 5 :* Multiples de `4` (`n % 4 == 0`) entre `0` et `9` → affiche *`0`*, *`4`*, *`8`*.
  6. *Bloc 6 :* Voyelles de `'hello'` dans `"aeiou"` : `'e'` et `'o'` (2 fois) → affiche *`2`*.
  7. *Bloc 7 :* `len(L)` vaut `4` et `L[1]` est `"ipad"` → affiche *`4 ipad`*.
  8. *Bloc 8 :* `S = 1 + 2 + 3 + 4 = 10` → affiche *`10`*.
])

// ==================== PAGE 9 : EXAMEN 2024-2025 (EXERCICES 2 & 3) + QUIZ ====================
#pagebreak()
= Sujet 2024-2025 (NumPy & SciPy) & Quiz d'Entraînement

== Exercice 2 : Module NumPy (Sujet officiel 2024-2025)
*Énoncé :* Créer `T = [10, 14, 18, 22, 26, 30]`, le transformer en matrice $M = mat(10, 14, 18; 22, 26, 30)$, puis afficher uniquement les éléments *divisibles par 5*.

#corrige("Correction complète de l'Exercice NumPy", [
  #code_sortie(
    ```python
    import numpy as np
    T = np.array([10, 14, 18, 22, 26, 30])
    M = T.reshape(2, 3)
    print("Matrice M :\n", M)
    div5 = M[M % 5 == 0]
    print("Divisibles par 5 :", div5)
    ```,
    [
      Matrice M : \
      [[10 14 18] \
      \ [22 26 30]] \
      Divisibles par 5 : [10 30]
    ],
  )
])

== Exercice 3 : Équation différentielle avec `odeint` (Entraînement)
*Énoncé :* Résoudre $x'(t) = -2x(t) + t$ avec $x(0) = 5$ sur $[0, 5]$ (500 points) et tracer la courbe.

#corrige("Correction complète de l'Exercice odeint", [
  ```python
  import numpy as np
  from scipy.integrate import odeint
  import matplotlib.pyplot as plt

  def deriv(x, t):
      return -2 * x + t

  t = np.linspace(0, 5, 500)
  x = odeint(deriv, 5, t)
  plt.plot(t, x); plt.xlabel("t"); plt.ylabel("x(t)"); plt.show()
  ```
])

== Quiz d'Entraînement Chrono (15 min — Corrigé en Page 10)
1. *`print(17 // 5, 17 % 5)` ?* #h(0.8em) a) `3.4 2` #h(0.8em) b) `3 2` #h(0.8em) c) `3 3` #h(0.8em) d) `2 3`
2. *`list(range(1, 10, 3))` ?* #h(0.8em) a) `[1, 4, 7, 10]` #h(0.8em) b) `[1, 3, 6, 9]` #h(0.8em) c) `[1, 4, 7]` #h(0.8em) d) `[0, 3, 6, 9]`
3. *Type de `x` après `x = input("Âge : ")` (saisie `25`) ?* #h(0.8em) a) `int` #h(0.8em) b) `float` #h(0.8em) c) `str` #h(0.8em) d) `bool`
4. *`L = [10, 20, 30, 40, 50]`. Que vaut `L[1:4]` ?* #h(0.8em) a) `[10, 20, 30, 40]` #h(0.8em) b) `[20, 30, 40]` #h(0.8em) c) `[20, 30, 40, 50]`
5. *Quelle erreur produit `int("abc")` ?* #h(0.8em) a) `TypeError` #h(0.8em) b) `ValueError` #h(0.8em) c) `NameError` #h(0.8em) d) `SyntaxError`
6. *Transformer `A` (12 éléments) en matrice $3 times 4$ :* #h(0.8em) a) `A.reshape(4, 3)` #h(0.8em) b) `A.resize(3, 4)` #h(0.8em) c) `A.reshape(3, 4)`
7. *Dans `M = np.array([[1, 2], [3, 4]])`, `M[1, 0]` vaut :* #h(0.8em) a) `1` #h(0.8em) b) `2` #h(0.8em) c) `3` #h(0.8em) d) `4`
8. *Extraire les éléments de `M` strictement $> 10$ :* #h(0.8em) a) `M[M > 10]` #h(0.8em) b) `M.filter(> 10)` #h(0.8em) c) `M(M > 10)`
9. *Tracer un diagramme en bâtons (barres) :* #h(0.8em) a) `plt.plot()` #h(0.8em) b) `plt.scatter()` #h(0.8em) c) `plt.bar()`
10. *Ordre des arguments dans `def deriv(...)` pour `odeint` :* #h(0.8em) a) `(t, x)` #h(0.8em) b) `(x, t)` #h(0.8em) c) `(x0, t)`

- *Mini-Exo 1 :* Afficher tous les nombres pairs de `2` à `20` inclus avec `for`.
- *Mini-Exo 2 :* Compter combien de notes sont `>= 10` dans `notes = [12, 8, 15, 9, 17]`.
- *Mini-Exo 3 :* Créer `V` (entiers de `1` à `9`) avec NumPy, le mettre en $3 times 3$, afficher somme et moyenne.

// ==================== PAGE 10 : CORRIGÉ DU QUIZ & FICHE MÉMO ====================
#pagebreak()
= Corrigé du Quiz & Fiche Mémo Ultime

#corrige("Corrigé du Quiz Chrono (Page 9)", [
  *Réponses QCM (1 pt chacun) :* \
  1. *b* (`3 2`) #h(1em) | #h(1em) 2. *c* (`[1, 4, 7]`) #h(1em) | #h(1em) 3. *c* (`str`) #h(1em) | #h(1em) 4. *b* (`[20, 30, 40]`) #h(1em) | #h(1em) 5. *b* (`ValueError`) \
  6. *c* (`A.reshape(3, 4)`) #h(1em) | #h(1em) 7. *c* (`3`) #h(1em) | #h(1em) 8. *a* (`M[M > 10]`) #h(1em) | #h(1em) 9. *c* (`plt.bar()`) #h(1em) | #h(1em) 10. *b* (`(x, t)`)

  *Solutions des Mini-Exercices :*
  *Mini-Exo 1 :*
  #code_sortie(
    ```python
    for i in range(2, 21, 2):
        print(i)
    ```,
    [2, 4, 6, ..., 20 #text(size: 7.5pt, weight: "regular")[(1 par ligne)]],
  )
  *Mini-Exo 2 :*
  #code_sortie(
    ```python
    notes = [12, 8, 15, 9, 17]
    nb = 0
    for n in notes:
        if n >= 10:
            nb = nb + 1
    print("Admis :", nb)
    ```,
    [Admis : 3],
  )
  *Mini-Exo 3 :*
  #code_sortie(
    ```python
    import numpy as np
    V = np.arange(1, 10)
    M = V.reshape(3, 3)
    print(np.sum(M), np.mean(M))
    ```,
    [45 5.0],
  )
])

#v(6pt)
== Fiche Mémo Ultime (À relire 10 min avant l'examen)

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#e0e7ff") } else { white },
  [*Thème*], [*Syntaxes essentielles à retenir par cœur*],
  [*Variables & Entrées*], [`a, b = 2, 4` • `n = int(input("n="))` • `7 // 2 == 3` • `7 % 2 == 1`],
  [*Conditions*], [`if cond:` ... `elif cond2:` ... `else:` (toujours `:` et 4 espaces d'indentation)],
  [*Boucles*], [`for i in range(n):` (`0` à `n-1`) • `range(a, b, pas)` (`b` exclu) • `for c in s:`],
  [*Listes & Fonctions*], [`len(L)` • `L[0]` (1er) • `L[-1]` (dernier) • `L[a:b]` • `def f(x): return ...`],
  [*NumPy*], [`import numpy as np` • `np.array([...])` • `np.arange(a, b, pas)` • `.reshape(l, c)` • `M[M % 5 == 0]`],
  [*Matplotlib*], [`import matplotlib.pyplot as plt` • `plt.plot(x, y)` • `plt.bar()` • `plt.scatter()` • `plt.legend()` • `plt.show()`],
  [*SciPy odeint*], [`from scipy.integrate import odeint` • `def deriv(x, t): return ...` • `t = np.linspace(t0, tmax, N)` • `x = odeint(deriv, x0, t)`],
)
