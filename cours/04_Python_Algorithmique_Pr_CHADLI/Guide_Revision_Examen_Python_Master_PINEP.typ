// Guide de Révision & Entraînement Examen — Python, NumPy, Matplotlib & SciPy
// Master PINEP (ENS Meknès) — Semestre 1

#set document(
  title: "Guide de Révision Examen : Algorithmique & Python",
  author: "Master PINEP - ENS Meknès",
)

#set page(
  paper: "a4",
  margin: (top: 2cm, bottom: 2cm, left: 1.8cm, right: 1.8cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#64748b"))
      #grid(
        columns: (1fr, 1fr),
        align(left)[Master PINEP — ENS Meknès (S1)],
        align(right)[Révision Python, NumPy & Examen 2024-2025],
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
  size: 10pt,
  fill: rgb("#1e293b"),
  lang: "fr",
)

#set par(justify: true, leading: 0.62em)
#set heading(numbering: "1.1.")

// Couleurs thème Slate / Indigo
#let primary = rgb("#312e81")
#let accent = rgb("#4f46e5")
#let slate-bg = rgb("#f8fafc")
#let border-col = rgb("#cbd5e1")
#let ok-bg = rgb("#f0fdf4")
#let ok-border = rgb("#16a34a")
#let warn-bg = rgb("#fffbeb")
#let warn-border = rgb("#d97706")
#let code-bg = rgb("#0f172a")

#show heading.where(level: 1): it => {
  v(10pt)
  block(
    width: 100%,
    fill: primary,
    inset: (x: 10pt, y: 7pt),
    radius: 4pt,
    text(fill: white, weight: "bold", size: 12pt, it),
  )
  v(4pt)
}

#show heading.where(level: 2): it => {
  v(7pt)
  text(fill: accent, weight: "bold", size: 10.5pt, it)
  v(2pt)
}

#show raw.where(block: true): it => block(
  width: 100%,
  fill: rgb("#f1f5f9"),
  stroke: (left: 3pt + accent, rest: 0.5pt + border-col),
  inset: 9pt,
  radius: 3pt,
  text(font: ("Consolas", "Courier New"), size: 9pt, fill: rgb("#0f172a"), it),
)

#show raw.where(block: false): it => box(
  fill: rgb("#e2e8f0"),
  inset: (x: 3pt, y: 1pt),
  radius: 2pt,
  text(font: ("Consolas", "Courier New"), size: 9pt, fill: rgb("#1e293b"), it),
)

#let astuce(titre, corps) = block(
  width: 100%,
  fill: warn-bg,
  stroke: (left: 3pt + warn-border, rest: 0.5pt + rgb("#fde68a")),
  inset: 9pt,
  radius: 3pt,
  [
    #text(weight: "bold", fill: rgb("#92400e"), [⚠ #titre]) \
    #corps
  ],
)

#let corrige(titre, corps) = block(
  width: 100%,
  fill: ok-bg,
  stroke: (left: 3pt + ok-border, rest: 0.5pt + rgb("#bbf7d0")),
  inset: 9pt,
  radius: 3pt,
  [
    #text(weight: "bold", fill: rgb("#166534"), [✓ #titre]) \
    #corps
  ],
)

#let fiche(titre, corps) = block(
  width: 100%,
  fill: slate-bg,
  stroke: 0.7pt + border-col,
  inset: 9pt,
  radius: 4pt,
  [
    #text(weight: "bold", fill: primary, titre) \
    #corps
  ],
)

// ==================== PAGE DE COUVERTURE / EN-TÊTE ====================
#block(
  width: 100%,
  fill: primary,
  inset: 16pt,
  radius: 6pt,
  [
    #text(fill: rgb("#c7d2fe"), size: 9pt, weight: "bold")[UNIVERSITÉ MOULAY ISMAÏL — ÉCOLE NORMALE SUPÉRIEURE DE MEKNÈS]
    #v(3pt)
    #text(fill: white, size: 17pt, weight: "bold")[Guide Complet de Révision : Algorithmique & Python]
    #v(4pt)
    #text(fill: rgb("#e0e7ff"), size: 10.5pt)[
      Master Pédagogie Innovante de l'Enseignement Primaire (M-PINEP) — Semestre 1 \
      Synthèse claire pour débutants, Exemples corrigés, Annales 2024-2025 & Quiz d'entraînement
    ]
  ],
)

#v(8pt)

#fiche("Objectif de ce document (orienté Examen)", [
  Les diapositives du cours (100 slides) résument le programme mais manquent parfois d'explications progressives. Ce guide reformule *tout le programme de façon simple et structurée*, en ciblant exactement les *3 grands axes tombés à l'examen 2024-2025* :
  1. *Trace d'exécution Python* : prévoir ce qu'affiche un programme (`if/else`, boucles `for`, `range`, listes, chaînes).
  2. *Module NumPy* : créer des tableaux, redimensionner en matrice (`reshape`), filtrer par condition (`M % 5 == 0`).
  3. *Graphiques Matplotlib & Résolution d'EDO (`SciPy odeint`)* : tracer des courbes et résoudre une équation différentielle $x' = f(x, t)$.
])

#outline(title: "Sommaire", indent: 1.2em, depth: 2)

// ==================== CHAPITRE 1 ====================
= Les Bases Indispensables : Variables, Types & Opérateurs

== Comprendre une variable simplement
Une *variable* est une boîte étiquetée dans la mémoire de l'ordinateur qui stocke une valeur. En Python, on n'a pas besoin de déclarer le type à l'avance : Python le devine automatiquement.

#table(
  columns: (auto, auto, 1fr, auto),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#e0e7ff") } else { white },
  [*Type Python*], [*Nom*], [*Rôle*], [*Exemple*],
  [`int`], [Entier], [Nombres sans virgule (positifs ou négatifs)], [`age = 24`],
  [`float`], [Flottant], [Nombres à virgule (avec un point `.`)], [`note = 15.5`],
  [`str`], [Chaîne (`string`)], [Texte entre guillemets `'...'` ou `"..."`], [`nom = "Sami"`],
  [`bool`], [Booléen], [Valeur logique : uniquement `True` ou `False`], [`admis = True`],
)

== Affectation multiple et pièges fréquents
En Python (et dans l'examen du prof !), on peut affecter plusieurs variables sur une seule ligne :
```python
a, b = 2, 4      # Équivalent à : a = 2 puis b = 4
s, c = 'hello', 0
```

#astuce("Pièges classiques d'examen sur les opérateurs", [
  - `/` donne toujours un décimal (`7 / 2` donne `3.5`).
  - `//` est la *division entière* (`7 // 2` donne `3`).
  - `%` est le *modulo (reste de la division)* : très utilisé pour tester la divisibilité !
    - `n % 2 == 0` signifie que `n` est *pair* (divisible par 2).
    - `n % 4 == 0` signifie que `n` est *divisible par 4*.
  - `=` sert à *affecter* une valeur (`a = 5`), tandis que `==` sert à *comparer* (`a == 5` renvoie `True` ou `False`).
  - `input("...")` renvoie *toujours une chaîne `str`*. Pour lire un nombre, il faut convertir : `x = int(input("Nombre : "))` ou `float(input(...))`.
])

// ==================== CHAPITRE 2 ====================
= Conditions (`if / else`) & Boucles (`for`, `range`)

== Les conditions : `if`, `elif`, `else`
Une condition exécute un bloc d'instructions *uniquement si* le test est vrai (`True`). *L'indentation (les 4 espaces à gauche)* est obligatoire en Python : c'est elle qui définit ce qui est *dans* le `if` et ce qui est *après* le `if`.

```python
note = 13
if note >= 10:
    print("Validé")       # Exécuté si note >= 10
else:
    print("Rattrapage")   # Exécuté sinon
print("Fin")              # Toujours exécuté (pas d'indentation)
```

== La boucle `for` et la fonction `range()`
La boucle `for` permet de répéter une action un nombre connu de fois, ou de parcourir chaque élément d'une chaîne/liste.

#table(
  columns: (auto, 1fr, auto),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#e0e7ff") } else { white },
  [*Syntaxe*], [*Signification*], [*Valeurs produites*],
  [`range(5)`], [De `0` jusqu'à `5 - 1` (la borne finale est *exclue*)], [`0, 1, 2, 3, 4`],
  [`range(2, 8)`], [De `2` inclus jusqu'à `8` *exclu*], [`2, 3, 4, 5, 6, 7`],
  [`range(2, 8, 2)`], [De `2` inclus jusqu'à `8` *exclu*, par pas de `2`], [`2, 4, 6`],
  [`for c in "chat":`], [Parcourt chaque lettre de la chaîne], [`'c'`, `'h'`, `'a'`, `'t'`],
)

#corrige("Exemple corrigé : tracer un programme pas à pas", [
  Que va afficher le code suivant ?
  ```python
  s, c = "bonjour", 0
  for lettre in s:
      if lettre in "aeiouy":
          c = c + 1
  print(c)
  ```
  *Méthode de résolution :* On suit `lettre` et `c` étape par étape. Les voyelles dans `"bonjour"` sont `'o'`, `'o'`, `'u'` → `c` augmente 3 fois. \
  *Affichage final :* `3` (car `print(c)` est en dehors de la boucle, un seul affichage à la fin).
])

// ==================== CHAPITRE 3 ====================
= Listes, Dictionnaires & Fonctions

== Manipuler les listes (`list`)
Une liste stocke plusieurs valeurs ordonnées entre crochets `[...]`. *Attention : le premier indice est toujours `0` !*

```python
L = ["laptop", "ipad", "iphone", "tablette"]
print(len(L))     # 4 (nombre d'éléments)
print(L[0])       # "laptop" (1er élément)
print(L[-1])      # "tablette" (dernier élément)
print(L[1:3])     # ["ipad", "iphone"] (indice 1 inclus à 3 exclu)
```

Opérations très fréquentes à l'examen sur une liste de nombres `L = [1, 2, 3, 4]` :
```python
S = 0
for x in L:
    S = S + x     # Additionne tous les éléments : 0+1+2+3+4 = 10
print(S)          # Affiche 10
```

== Définir une fonction (`def`)
Une fonction regroupe un calcul réutilisable. `return` renvoie le résultat (indispensable pour `odeint` !).
```python
def carre(x):
    return x * x

y = carre(5)      # y vaut 25
```

// ==================== CHAPITRE 4 ====================
= Module NumPy : Tableaux & Matrices

`NumPy` est la bibliothèque utilisée pour le calcul numérique (vecteurs et matrices). On l'importe toujours ainsi :
```python
import numpy as np
```

== Créer un tableau 1D et le transformer en matrice 2D
- `T = np.array([10, 14, 18, 22, 26, 30])` : crée un tableau à 1 dimension (6 éléments).
- Astuce rapide pour une suite régulière : `T = np.arange(10, 31, 4)` donne exactement `[10, 14, 18, 22, 26, 30]`.
- `M = T.reshape(2, 3)` : transforme le vecteur de 6 éléments en *matrice de 2 lignes et 3 colonnes* :
  $ M = mat(10, 14, 18; 22, 26, 30) $

== Filtrage conditionnel & fonctions utiles
Pour extraire uniquement les éléments qui vérifient une condition (ex. *divisibles par 5*), on utilise un masque booléen :
```python
div5 = M[M % 5 == 0]
print(div5)       # Affiche : [10 30]
```

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  fill: (_, row) => if row == 0 { rgb("#e0e7ff") } else { white },
  [*Instruction NumPy*], [*Ce qu'elle fait*],
  [`np.linspace(0, 10, 5)`], [Crée 5 valeurs régulièrement espacées entre `0` et `10` inclus.],
  [`np.zeros((2, 3))`], [Crée une matrice $2 times 3$ remplie de `0`.],
  [`np.ones((2, 3))`], [Crée une matrice $2 times 3$ remplie de `1`.],
  [`M.shape`], [Renvoie les dimensions de `M`, ici `(2, 3)`.],
  [`np.sum(M)` / `np.mean(M)`], [Calcule la somme / la moyenne de tous les éléments de `M`.],
  [`np.max(M)` / `np.min(M)`], [Renvoie le maximum / le minimum de `M`.],
  [`M[0, 1]`], [Élément ligne `0`, colonne `1` (ici `14`).],
)

// ==================== CHAPITRE 5 ====================
= Graphiques `Matplotlib` & Équations Différentielles (`odeint`)

== Les 3 graphiques à connaître (`matplotlib.pyplot as plt`)
```python
import matplotlib.pyplot as plt

plt.plot(x, y, label="courbe", color="green", linestyle="dashed", marker="o")
plt.bar(jours, presents, color="orange")      # Diagramme en bâtons
plt.scatter(maths, physique, color="blue")    # Nuage de points
plt.xlabel("Axe X")
plt.ylabel("Axe Y")
plt.title("Mon titre")
plt.legend()       # Affiche les étiquettes (label)
plt.show()         # Affiche la fenêtre graphique
```

== Résoudre une équation différentielle avec `scipy.integrate.odeint`
Pour résoudre numériquement une équation différentielle du 1er ordre $x'(t) = f(x, t)$ avec condition initiale $x(t_0) = x_0$, le code suit toujours *exactement 5 étapes* :

```python
import numpy as np
from scipy.integrate import odeint
import matplotlib.pyplot as plt

# 1. Définir la dérivée x' = f(x, t)
def deriv(x, t):
    return x * t          # Ici x' = x * t

# 2. Définir l'intervalle de temps t
t = np.linspace(0, 1.1, 1000)

# 3. Condition initiale x(t=0) = 1
x0 = 1

# 4. Résoudre avec odeint(fonction, condition_initiale, temps)
x = odeint(deriv, x0, t)

# 5. Tracer la solution x(t)
plt.plot(t, x)
plt.show()
```

#astuce("Attention à l'ordre des paramètres dans deriv(x, t) !", [
  Dans `odeint`, la fonction dérivée prend *toujours `x` (la fonction inconnue) en premier*, puis *`t` (le temps) en second* : `def deriv(x, t):`. Inverser les deux est une erreur classique !
])

// ==================== CHAPITRE 6 ====================
= Sujet Type Examen 2024-2025 — Énoncé & Correction Détaillée

== Partie I — Exercice 1 : Prévoir l'affichage des blocs Python

#table(
  columns: (1fr, 1fr),
  inset: 8pt,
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
  [*Bloc 7 (Listes)* \ ```python
  L = ["laptop", "ipad", "iphone", "tablette"]
  n = len(L)
  print(n, L[1])
  ```],
  [*Bloc 8 (Somme)* \ ```python
  L = [1, 2, 3, 4]
  S = 0
  for x in L:
      S = S + x
  print(S)
  ```],
)

#corrige("Correction complète de l'Exercice 1", [
  1. *Bloc 1 :* `b = 4`, donc `b > 10` est *Faux*. On saute le `if`. `c = 2 + 4 = 6`. → *`2 4 6`*
  2. *Bloc 2 :* `b > 10` est *Faux*, donc on passe dans le `else` : `a = b` donc `a = 4`. Puis `c = 4 + 4 = 8`. → *`4 4 8`*
  3. *Bloc 3 :* `range(5)` génère `0, 1, 2, 3, 4` (un nombre par ligne) → *`0` / `1` / `2` / `3` / `4`*
  4. *Bloc 4 :* `range(2, 8, 2)` commence à `2`, avance de `2`, s'arrête avant `8` → *`2` / `4` / `6`*
  5. *Bloc 5 :* Parmi `0..9`, les multiples de `4` (`n % 4 == 0`) sont `0, 4, 8` → *`0` / `4` / `8`*
  6. *Bloc 6 :* Dans `'hello'`, les voyelles présentes dans `"aeiou"` sont `'e'` et `'o'` (2 voyelles) → *`2`*
  7. *Bloc 7 :* `len(L)` vaut `4` et `L[1]` est le 2ème élément `"ipad"` → *`4 ipad`*
  8. *Bloc 8 :* `S = 1 + 2 + 3 + 4 = 10` → *`10`*
])

== Exercice 2 : Module NumPy (Sujet 2024-2025)
*Énoncé :* À l'aide de fonctions `numpy`, écrire un programme pour :
1. Créer le tableau unidimensionnel `T = [10, 14, 18, 22, 26, 30]`.
2. Transformer ce tableau en une matrice $M = mat(10, 14, 18; 22, 26, 30)$.
3. Afficher uniquement les éléments de la matrice qui sont *divisibles par 5*.

#corrige("Correction de l'Exercice NumPy", [
  ```python
  import numpy as np

  # 1. Créer le tableau 1D (ou np.arange(10, 31, 4))
  T = np.array([10, 14, 18, 22, 26, 30])

  # 2. Transformer en matrice 2 lignes x 3 colonnes
  M = T.reshape(2, 3)
  print("Matrice M :\n", M)

  # 3. Afficher uniquement les éléments divisibles par 5
  print("Divisibles par 5 :", M[M % 5 == 0])   # Affiche [10 30]
  ```
])

== Exercice 3 : Entraînement supplémentaire `odeint` (type Examen)
*Énoncé d'entraînement :* En utilisant `odeint` de `scipy.integrate`, écrire un programme Python qui résout l'équation différentielle suivante sur $[0, 5]$ avec 200 points, et trace la courbe :
$ x'(t) = -2 x(t) + t quad "avec" quad x(0) = 5 $

#corrige("Correction de l'exercice d'entraînement odeint", [
  ```python
  import numpy as np
  from scipy.integrate import odeint
  import matplotlib.pyplot as plt

  def deriv(x, t):
      return -2 * x + t

  t = np.linspace(0, 5, 200)
  x0 = 5
  x = odeint(deriv, x0, t)

  plt.plot(t, x, label="x(t)")
  plt.xlabel("Temps t")
  plt.ylabel("x(t)")
  plt.title("Résolution de x' = -2x + t")
  plt.legend()
  plt.show()
  ```
])

// ==================== CHAPITRE 7 ====================
#pagebreak()
= Quiz d'Entraînement Chrono (Auto-évaluation)

Testez-vous *sans regarder le corrigé* (objectif : moins de 15 minutes).

== Questions à Choix Multiple (QCM)
1. *Que renvoie `print(17 // 5, 17 % 5)` ?* \
   a) `3.4 2` #h(1.5em) b) `3 2` #h(1.5em) c) `3 3` #h(1.5em) d) `2 3`
2. *Quelle suite produit `list(range(1, 10, 3))` ?* \
   a) `[1, 4, 7, 10]` #h(1.5em) b) `[1, 3, 6, 9]` #h(1.5em) c) `[1, 4, 7]` #h(1.5em) d) `[0, 3, 6, 9]`
3. *Quel est le type de `x` après `x = input("Entrez votre âge : ")` si l'utilisateur tape `25` ?* \
   a) `int` #h(1.5em) b) `float` #h(1.5em) c) `str` #h(1.5em) d) `bool`
4. *Soit `L = [10, 20, 30, 40, 50]`. Que vaut `L[1:4]` ?* \
   a) `[10, 20, 30, 40]` #h(1.5em) b) `[20, 30, 40]` #h(1.5em) c) `[20, 30, 40, 50]` #h(1.5em) d) `[10, 20, 30]`
5. *Que faut-il importer pour utiliser `array()` et `linspace()` ?* \
   a) `import matplotlib.pyplot as plt` #h(1.5em) b) `import numpy as np` #h(1.5em) c) `import scipy` #h(1.5em) d) `import math`
6. *Comment transformer un tableau `A` de 12 éléments en matrice de 3 lignes et 4 colonnes ?* \
   a) `A.reshape(4, 3)` #h(1.5em) b) `A.resize(3, 4)` #h(1.5em) c) `A.reshape(3, 4)` #h(1.5em) d) `np.matrix(A, 3)`
7. *Dans `M = np.array([[1, 2], [3, 4]])`, que donne `M[1, 0]` ?* \
   a) `1` #h(1.5em) b) `2` #h(1.5em) c) `3` #h(1.5em) d) `4`
8. *Quelle instruction affiche les éléments de `M` strictement supérieurs à `10` ?* \
   a) `M[M > 10]` #h(1.5em) b) `M.filter(> 10)` #h(1.5em) c) `M(M > 10)` #h(1.5em) d) `if M > 10`
9. *Pour tracer un diagramme en bâtons (barres) avec Matplotlib, on utilise :* \
   a) `plt.plot()` #h(1.5em) b) `plt.scatter()` #h(1.5em) c) `plt.bar()` #h(1.5em) d) `plt.hist()`
10. *Dans `def deriv(x, t):` pour `odeint(deriv, x0, t)`, quel est l'ordre correct des arguments ?* \
    a) `(t, x)` #h(1.5em) b) `(x, t)` #h(1.5em) c) `(x0, t)` #h(1.5em) d) Peu importe

== Mini-Exercices d'entraînement
- *Mini-Exo A :* Écrire une boucle `for` qui affiche tous les nombres pairs entre `1` et `20` inclus.
- *Mini-Exo B :* Soit `notes = [12, 8, 15, 9, 17]`. Écrire un petit script Python qui compte combien de notes sont `>= 10`.
- *Mini-Exo C :* Créer avec NumPy un tableau `V` contenant les nombres de `1` à `9`, le transformer en matrice $3 times 3$, puis afficher sa somme totale et sa moyenne.

#v(12pt)
#corrige("Corrigé du Quiz & des Mini-Exercices", [
  *Réponses QCM :*
  1. *b* (`3 2`) | 2. *c* (`[1, 4, 7]`, car `10` est exclu) | 3. *c* (`str`) | 4. *b* (`[20, 30, 40]`) | 5. *b* (`import numpy as np`) | 6. *c* (`A.reshape(3, 4)`) | 7. *c* (`3` : ligne 1, colonne 0) | 8. *a* (`M[M > 10]`) | 9. *c* (`plt.bar()`) | 10. *b* (`(x, t)`).

  *Solutions Mini-Exercices :*
  - *Mini-Exo A :*
    ```python
    for i in range(2, 21, 2):
        print(i)
    ```
  - *Mini-Exo B :*
    ```python
    notes = [12, 8, 15, 9, 17]
    nb = 0
    for n in notes:
        if n >= 10:
            nb = nb + 1
    print("Admis :", nb)   # Affiche 3
    ```
  - *Mini-Exo C :*
    ```python
    import numpy as np
    V = np.arange(1, 10)
    M = V.reshape(3, 3)
    print("Somme :", np.sum(M), "Moyenne :", np.mean(M))
    ```
])
