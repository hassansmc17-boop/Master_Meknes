// Banque de QCM & Compréhension — 100% basée sur le Cours de 100 pages (Pr. A. CHADLI)
// Master PINEP (ENS Meknès) — Semestre 1 — Édition Impression Noir & Blanc

#set document(
  title: "Banque QCM Examen : Informatique & Python (50 Questions)",
  author: "Master PINEP - ENS Meknès",
)

#set page(
  paper: "a4",
  margin: (top: 1.5cm, bottom: 1.5cm, left: 1.5cm, right: 1.5cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.3pt, fill: rgb("#475569"))
      #grid(
        columns: (1fr, 1fr),
        align(left)[Master PINEP — ENS Meknès (S1)],
        align(right)[Banque QCM Examen — Cours Python 100p (Pr. A. CHADLI)],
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
      align(left)[Module M104 — Préparation QCM (50 Questions + Corrigés)],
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

// Palette haute lisibilité Noir & Blanc
#let primary = rgb("#000000")
#let accent = rgb("#111111")
#let border-col = rgb("#333333")

#show heading.where(level: 1): it => {
  v(5pt)
  block(
    width: 100%,
    fill: rgb("#f1f5f9"),
    stroke: (left: 4pt + primary, bottom: 1pt + primary, top: 0.4pt + border-col, right: 0.4pt + border-col),
    inset: (x: 9pt, y: 5pt),
    radius: 2pt,
    breakable: false,
    text(fill: primary, weight: "bold", size: 10.5pt, it),
  )
  v(3pt)
}

#show raw.where(block: true): it => block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 2pt + primary, rest: 0.4pt + border-col),
  inset: 5.5pt,
  radius: 2pt,
  breakable: false,
  text(font: ("Consolas", "Courier New"), size: 8.3pt, fill: rgb("#000000"), it),
)

#show raw.where(block: false): it => box(
  fill: rgb("#f1f5f9"),
  stroke: 0.3pt + rgb("#cbd5e1"),
  inset: (x: 2.5pt, y: 0.8pt),
  radius: 2pt,
  text(font: ("Consolas", "Courier New"), size: 8.4pt, fill: rgb("#000000"), it),
)

#let fiche(titre, corps) = block(
  width: 100%,
  fill: white,
  stroke: 0.8pt + primary,
  inset: 8pt,
  radius: 3pt,
  breakable: false,
  [
    #text(weight: "bold", fill: primary, titre) \
    #corps
  ],
)

#let choix(l) = box(
  baseline: 2pt,
  circle(
    radius: 4.8pt,
    stroke: 0.75pt + black,
    inset: 0pt,
    align(center + horizon, text(
      size: 7.5pt,
      weight: "bold",
      fill: black,
      top-edge: "bounds",
      bottom-edge: "bounds",
      l,
    )),
  ),
)

#let qcm(num, enonce, a, b, c, d) = block(
  width: 100%,
  inset: (bottom: 3.5pt),
  breakable: false,
  [
    *Q#num.* #enonce \
    #h(0.6em) #choix("a") #h(0.25em) #a #h(1.1em) #choix("b") #h(0.25em) #b #h(1.1em) #choix("c") #h(0.25em) #c #h(1.1em) #choix("d") #h(0.25em) #d
  ],
)

// Grille 2x2 (2 colonnes x 2 lignes) pour les choix longs
#let qcm2(num, enonce, a, b, c, d) = block(
  width: 100%,
  inset: (bottom: 4pt),
  breakable: false,
  [
    *Q#num.* #enonce
    #v(2pt)
    #pad(left: 0.6em, grid(
      columns: (1fr, 1fr),
      column-gutter: 10pt,
      row-gutter: 3.5pt,
      [#choix("a") #h(0.25em) #a], [#choix("b") #h(0.25em) #b],
      [#choix("c") #h(0.25em) #c], [#choix("d") #h(0.25em) #d],
    ))
  ],
)

#let qcm_code(num, enonce, code, a, b, c, d) = block(
  width: 100%,
  inset: (bottom: 4pt),
  breakable: false,
  [
    *Q#num.* #enonce
    #grid(
      columns: (1.25fr, 1fr),
      gutter: 8pt,
      code,
      stack(
        spacing: 3.5pt,
        [#choix("a") #h(0.25em) #a],
        [#choix("b") #h(0.25em) #b],
        [#choix("c") #h(0.25em) #c],
        [#choix("d") #h(0.25em) #d],
      ),
    )
  ],
)

// ==================== EN-TÊTE ====================
#block(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (left: 5pt + primary, rest: 1pt + primary),
  inset: 12pt,
  radius: 4pt,
  [
    #text(fill: accent, size: 8.2pt, weight: "bold")[UNIVERSITÉ MOULAY ISMAÏL — ÉCOLE NORMALE SUPÉRIEURE DE MEKNÈS]
    #v(2pt)
    #text(fill: primary, size: 15.5pt, weight: "bold")[Banque QCM Examen : Informatique & Python (50 Questions)]
    #v(3pt)
    #text(fill: accent, size: 9.3pt)[
      Master PINEP (S1) — 100% aligné sur les 9 chapitres du cours du Pr. A. CHADLI (100 slides) & la compréhension \
      Édition Noir & Blanc imprimable (6 pages) • Questions par chapitre • Corrigés détaillés avec justification
    ]
  ],
)

#v(5pt)
#fiche("Comment s'entraîner efficacement pour un examen QCM ?", [
  - *Règle 1 :* Ne cochez pas au hasard — dans un QCM de compréhension, *deux réponses se ressemblent souvent* (ex. `int(3.9)` = `3` par *troncature*, pas `4` par arrondi ; `range(5)` s'arrête à `4`, pas `5`).
  - *Règle 2 :* Faites d'abord les *50 QCM* sur feuille (Pages 1 à 5), puis vérifiez chaque réponse avec son explication (Page 6).
])

// ==================== CHAPITRE 1 & 2 ====================
= 1. Introduction, Algorithmes & Variables (Slides 1–13)

#qcm2(1, [Un *algorithme* informatique est défini dans le cours comme :],
  [Un logiciel payant], [Une suite finie de règles sur des données], [Uniquement du code Python], [Une mémoire RAM])

#qcm(2, [Python est un langage :],
  [Compilé uniquement], [De bas niveau (binaire)], [De haut niveau et interprété], [Créé en 2010])

#qcm2(3, [En Python, toute variable stockée en mémoire possède exactement trois caractéristiques :],
  [Un nom, une valeur et un type], [Un nom, une couleur et une taille], [Un fichier, un dossier et un type], [Une boucle, un test et un nom])

#qcm(4, [Que renvoie `int(3.9)` en Python (voir slide 12 : conversion float → int) ?],
  [`4` (arrondi)], [`3` (troncature)], [`3.9`], [`Erreur`])

#qcm_code(5, [Que va afficher ce programme (affectation multiple, slide 13) ?],
  ```python
  x, y = 10, 20
  x, y = y + 1, x + 1
  print(x, y)
  ```,
  [`21 22`], [`21 11`], [`11 21`], [`10 20`])

// ==================== CHAPITRE 3 & 4 ====================
= 2. Environnement, Lecture (`input`) & Écriture (`print`) (Slides 10–15)

#qcm(6, [Quel outil en ligne (sans installation) est présenté dans le cours pour exécuter Python ?],
  [Photoshop], [Google Colab / Jupyter], [Microsoft Word], [PowerPoint])

#qcm2(7, [Que renvoie toujours la fonction `input("Entrer B : ")` si l'utilisateur tape `20` ?],
  [L'entier `20` (`int`)], [Le décimal `20.0` (`float`)], [La chaîne `"20"` (`str`)], [Le booléen `True`])

#qcm_code(8, [Que va afficher l'instruction `print()` avec `sep` et `end` (slide 15) ?],
  ```python
  print('09', '12', sep='-', end='!')
  print('2026')
  ```,
  [`09 12 2026`], [`09-12!2026`], [`09-12` puis `2026` à la ligne], [`0912!2026`])

#qcm_code(9, [Que va afficher cette f-string (slide 15) ?],
  ```python
  nom = "Alice"
  age = 21
  print(f"Bonjour {nom}, {age} ans")
  ```,
  [`Bonjour nom, age ans`], [`Bonjour Alice, 21 ans`], [`f"Bonjour Alice, 21 ans"`], [`Erreur de syntaxe`])

#qcm_code(10, [Que se passe-t-il si on exécute ces 2 lignes sans convertir `B` ?],
  ```python
  B = input("Année : ")   # saisie: 2000
  print(2026 - B)
  ```,
  [Affiche `26`], [Affiche `2026-2000`], [`TypeError` (soustraire `str` d'un `int`)], [`NameError`])

// ==================== CHAPITRE 5 ====================
= 3. Tests (`if / elif / else`) & Boucles (`while`, `for`, `break`, `continue`) (Slides 16–34)

#qcm2(11, [En Python, qu'est-ce qui délimite les instructions appartenant à un bloc `if` ou `for` ?],
  [Les accolades `{ }`], [Les mots `Début` et `Fin`], [L'indentation (décalage à droite)], [Les points-virgules `;`])

#qcm_code(12, [Que va afficher ce bloc conditionnel (slide 19) ?],
  ```python
  x, y = 6, 10
  if x < y:
      print(x)
  else:
      print(y)
  print("fin")
  ```,
  [`6` uniquement], [`10` et `fin`], [`6` puis `fin`], [`6`, `10` et `fin`])

#qcm(13, [Quelle liste d'entiers génère `list(range(2, 10, 3))` ?],
  [`[2, 5, 8, 10]`], [`[2, 5, 8]`], [`[2, 4, 6, 8]`], [`[0, 3, 6, 9]`])

#qcm_code(14, [Quel est le rôle de `break` dans cette boucle (slide 34) ?],
  ```python
  for i in range(10):
      if i == 3:
          break
      print(i, end=" ")
  ```,
  [`0 1 2`], [`0 1 2 3`], [`0 1 2 4 5 6 7 8 9`], [Boucle infinie])

#qcm_code(15, [Quel est le rôle de `continue` dans cette boucle (slide 34) ?],
  ```python
  for i in range(5):
      if i == 3:
          continue
      print(i, end=" ")
  ```,
  [`0 1 2`], [`0 1 2 3 4`], [`0 1 2 4`], [`3`])

#qcm_code(16, [Combien de fois s'exécute cette boucle `while` (slide 29) ?],
  ```python
  i = 0
  while i < 3:
      print(i, end=" ")
      i = i + 1
  ```,
  [`0 1 2 3` (4 fois)], [`0 1 2` (3 fois)], [`1 2 3` (3 fois)], [Ne s'exécute jamais])

// ==================== CHAPITRE 6 ====================
= 4. Listes, Tuples & Dictionnaires (Slides 35–54)

#qcm2(17, [Quelle est la différence fondamentale entre une *liste* `[...]` et un *tuple* `(...)` (slide 48) ?],
  [Un tuple ne peut contenir que des nombres], [Un tuple ne peut plus être modifié (immuable)], [Un tuple n'a pas d'indices], [Aucune différence])

#qcm_code(18, [Que va afficher ce découpage (slicing) et indiçage négatif (slides 39–42) ?],
  ```python
  L = ['A', 'B', 'C', 'D', 'E', 'F']
  print(L[-1], L[1:3])
  ```,
  [`F ['B', 'C', 'D']`], [`F ['B', 'C']`], [`A ['B', 'C']`], [`E ['A', 'B']`])

#qcm_code(19, [Que produit l'opérateur `*` et `+` sur les listes (slides 37, 41) ?],
  ```python
  L1 = [1, 2]
  L2 = [3]
  print(L1 + L2 * 2)
  ```,
  [`[1, 2, 3, 3]`], [`[1, 2, 6]`], [`[2, 4, 6]`], [`Erreur`])

#qcm(20, [Quelle méthode ajoute un élément `x` à la *fin* d'une liste `L` (slide 40) ?],
  [`L.add(x)`], [`L.push(x)`], [`L.append(x)`], [`L.insert(x)`])

#qcm2(21, [Dans un dictionnaire `d = {"nom": "Aymane", "age": 22}`, que renvoie `d.get("ville", "Meknès")` (slide 50) ?],
  [`KeyError`], [`None`], [`"Meknès"` (valeur par défaut)], [`"nom"`])

#qcm_code(22, [Que va afficher ce code avec `.copy()` sur un dictionnaire (slide 53) ?],
  ```python
  livre = {"annee": 1857}
  copie = livre.copy()
  copie["annee"] = 1861
  print(livre["annee"], copie["annee"])
  ```,
  [`1861 1861`], [`1857 1857`], [`1857 1861`], [`KeyError`])

// ==================== CHAPITRE 7 ====================
= 5. Fonctions, Modules & Packages (Slides 55–74)

#qcm2(23, [Quelle est la différence entre `return x` et `print(x)` dans une fonction ?],
  [Aucune différence], [`return` renvoie une valeur réutilisable, `print` affiche seulement], [`print` arrête la fonction], [`return` affiche à l'écran])

#qcm_code(24, [Que va afficher cette fonction avec argument par défaut (slide 63) ?],
  ```python
  def info(nom, age=50):
      print(nom, age)
  info("Ahmed")
  ```,
  [`Erreur (argument manquant)`], [`Ahmed None`], [`Ahmed 50`], [`nom 50`])

#qcm2(25, [Que fait la fonction intégrée `dir(math)` vue à la slide 71 ?],
  [Supprime le module `math`], [Liste tous les noms de fonctions/variables dans `math`], [Crée un dossier `math`], [Calcule la racine carrée])

#qcm(26, [Comment appelle-t-on la fonction `sqrt` si on a écrit `from math import sqrt` (slide 68) ?],
  [`math.sqrt(9)`], [`sqrt(9)`], [`import.sqrt(9)`], [`from.sqrt(9)`])

#qcm2(27, [Que génère `random.randint(1, 6)` (slide 72) ?],
  [Un entier aléatoire entre `1` et `5`], [Un entier aléatoire entre `1` et `6` inclus], [Un décimal entre `1` et `6`], [La liste `[1, 2, 3, 4, 5, 6]`])

#qcm2(28, [Dans le cours (slide 74), qu'est-ce qu'un *Package* Python ?],
  [Une seule variable], [Une collection de modules Python], [Un éditeur de texte], [Une boucle `for`])

// ==================== CHAPITRE 8 ====================
= 6. Graphiques avec Matplotlib (Slides 75–93)

#qcm2(29, [Si on donne *une seule liste* à `plt.plot([2, 4, 1])` (slide 79), comment Matplotlib l'interprète-t-il ?],
  [Comme les valeurs de `x`], [Comme les valeurs de `y`, avec `x = [0, 1, 2]` automatique], [Il affiche une erreur], [Il trace un diagramme en barres])

#qcm(30, [Quelle fonction permet de tracer un diagramme à barres *horizontal* (slide 86) ?],
  [`plt.bar()`], [`plt.barh()`], [`plt.hbar()`], [`plt.scatter()`])

#qcm(31, [Quelle fonction trace un *nuage de points* (ex. notes de maths vs physique, slides 88–92) ?],
  [`plt.plot()`], [`plt.bar()`], [`plt.scatter()`], [`plt.pie()`])

#qcm2(32, [À quoi sert `plt.legend()` dans un graphique contenant plusieurs courbes (slide 83) ?],
  [À sauvegarder l'image], [À afficher les étiquettes (`label=...`) des courbes], [À effacer le graphique], [À changer la couleur])

// ==================== CHAPITRE 9 ====================
= 7. Tableaux NumPy & SciPy (`odeint` / `fsolve`) (Slides 73, 94–100)

#qcm(33, [Comment importe-t-on conventionnellement NumPy (slide 96) ?],
  [`import numpy as plt`], [`import numpy as np`], [`from numpy import *`], [`use numpy`])

#qcm_code(34, [Quelle est la dimension (`shape`) du tableau `B` suivant (slide 97) ?],
  ```python
  import numpy as np
  B = np.array([[1, 2, 3], [4, 5, 6]])
  print(B.shape)
  ```,
  [`(3, 2)`], [`(2, 3)`], [`(6,)`], [`(2, 2)`])

#qcm(35, [Que produit `np.arange(4)` (slide 98) ?],
  [`array([1, 2, 3, 4])`], [`array([0, 1, 2, 3])`], [`array([0, 1, 2, 3, 4])`], [`[4]`])

#qcm(36, [Dans `T = np.array([12, 25, 34, 56, 87])`, que vaut `T[1:3]` (slide 100) ?],
  [`[12, 25, 34]`], [`[25, 34, 56]`], [`[25, 34]`], [`[34, 56]`])

#qcm_code(37, [Que va afficher ce filtrage conditionnel (Examen 2024-2025) ?],
  ```python
  M = np.array([[10, 14, 18], [22, 26, 30]])
  print(M[M % 5 == 0])
  ```,
  [`[10 30]`], [`[14 18 22 26]`], [`[[True False False] ...]`], [`Erreur`])

#qcm(38, [Quelle fonction de `scipy.integrate` résout une équation différentielle $x' = f(x, t)$ ?],
  [`fsolve`], [`odeint`], [`linspace`], [`reshape`])

#qcm(39, [Dans `def deriv(x, t):` utilisé par `odeint(deriv, x0, t)`, quel paramètre est *en premier* ?],
  [Le temps `t`], [La variable d'état `x`], [La condition initiale `x0`], [Le nombre de points])

#qcm2(40, [Que génère `np.linspace(0, 10, 5)` ?],
  [5 valeurs régulièrement espacées de `0` à `10` inclus], [Des entiers de `0` à `5`], [10 valeurs de `0` à `5`], [Une matrice $5 times 10$])

// ==================== SYNTHÈSE PIÈGES & ERREURS ====================
= 8. Compréhension & Détection d'Erreurs (Questions Pièges)

#qcm(41, [Quelle erreur provoque l'accès à `L[5]` sur une liste `L = [10, 20, 30]` ?],
  [`ValueError`], [`IndexError`], [`KeyError`], [`TypeError`])

#qcm2(42, [Quelle erreur provoque `np.arange(6).reshape(2, 4)` ?],
  [`IndexError`], [`SyntaxError`], [`ValueError` (6 éléments ne tiennent pas dans $2 times 4 = 8$)], [`ZeroDivisionError`])

#qcm(43, [Quelle erreur provoque l'oubli de `:` à la fin de `if x > 0` ?],
  [`IndentationError`], [`SyntaxError`], [`NameError`], [`TypeError`])

#qcm_code(44, [Que va afficher ce code (attention à la portée et à `return`) ?],
  ```python
  def f(a, b):
      return a + b
  res = f(3, 4) * 2
  print(res)
  ```,
  [`7`], [`14`], [`10`], [`TypeError`])

#qcm_code(45, [Que va afficher ce compteur de voyelles (Examen 2024-2025) ?],
  ```python
  s, c = "ecole", 0
  for ch in s:
      if ch in "aeiou":
          c = c + 1
  print(c)
  ```,
  [`2`], [`3`], [`5`], [`1`])

#qcm(46, [Que renvoie l'expression `type(True)` en Python ?],
  [`<class 'int'>`], [`<class 'str'>`], [`<class 'bool'>`], [`<class 'float'>`])

#qcm(47, [Quelle méthode supprime et renvoie le *dernier* élément d'une liste `L` (slide 40) ?],
  [`L.remove()`], [`L.pop()`], [`L.clear()`], [`L.delete()`])

#qcm_code(48, [Que va afficher ce calcul sur les opérateurs `//` et `%` ?],
  ```python
  a, b = 17, 5
  print(a // b, a % b)
  ```,
  [`3.4 2`], [`3 2`], [`3 3`], [`2 3`])

#qcm(49, [Quelle commande affiche la table de multiplication par 9 avec `range()` (slide 46) ?],
  [`list(range(9, 90, 9))`], [`list(range(9, 91, 9))`], [`list(range(0, 90, 10))`], [`range(9, 91)`])

#qcm2(50, [Dans `plt.plot(x, y, color='green', linestyle='dashed', marker='o')`, que fait `marker='o'` ?],
  [Supprime la légende], [Affiche un point rond sur chaque coordonnée `(x, y)`], [Change le titre], [Trace des barres])

// ==================== CORRIGÉS DÉTAILLÉS ====================
#pagebreak()
= Corrigé Complet & Justifications (Questions 1 à 50)

#set text(size: 7.5pt)
#table(
  columns: (auto, auto, 1fr),
  inset: 2.7pt,
  fill: (_, row) => if row == 0 { rgb("#f1f5f9") } else { white },
  [*Q*], [*Rép.*], [*Explication basée sur le cours (100 slides)*],
  [1], [*b*], [Un algorithme est une suite finie de règles appliquées aux données d'entrée pour obtenir une sortie (slide 3).],
  [2], [*c*], [Python est un langage de *haut niveau* (lisible) et *interprété* ligne par ligne (slides 4 et 9).],
  [3], [*a*], [Toute variable a un *identifiant (nom)*, une *valeur* et un *type* (slide 5).],
  [4], [*b*], [La conversion `float → int` effectue une *troncature* (coupe après la virgule), jamais un arrondi (slide 12).],
  [5], [*b*], [Les expressions à droite (`20+1=21`, `10+1=11`) sont toutes évaluées *avant* d'être rangées dans `x, y` (slide 13).],
  [6], [*b*], [Google Colab et Jupyter permettent de coder Python dans le navigateur sans installation (slide 11).],
  [7], [*c*], [`input()` renvoie *toujours* une chaîne de caractères (`str`), même si on tape des chiffres (slide 14).],
  [8], [*b*], [`sep='-'` met `-` entre `'09'` et `'12'`, et `end='!'` remplace le retour à la ligne par `!` avant `2026`.],
  [9], [*b*], [Une `f"..."` remplace `{nom}` et `{age}` par les valeurs des variables `Alice` et `21` (slide 15).],
  [10], [*c*], [`B` étant une `str`, `2026 - "2000"` lève une `TypeError`. Il faut écrire `int(input(...))`.],
  [11], [*c*], [Python utilise obligatoirement l'*indentation* (décalage de 4 espaces) pour grouper les blocs (slide 19).],
  [12], [*c*], [`6 < 10` est Vrai → affiche `6`. Puis `print("fin")` est hors du `if/else`, donc s'affiche aussi.],
  [13], [*b*], [`range(2, 10, 3)` part de `2`, avance de `3`, s'arrête *avant* `10` → `[2, 5, 8]` (slide 32).],
  [14], [*a*], [`break` interrompt définitivement la boucle dès que `i == 3` → affiche `0 1 2` (slide 34).],
  [15], [*c*], [`continue` saute seulement l'itération `i == 3` et passe à `4` → affiche `0 1 2 4` (slide 34).],
  [16], [*b*], [`i` prend les valeurs `0`, `1`, `2` (3 fois) ; à `i = 3`, `3 < 3` est Faux et la boucle s'arrête (slide 29).],
  [17], [*b*], [Un *tuple* `(1, 2)` est *immuable* : on ne peut plus le modifier après création (slide 48).],
  [18], [*b*], [`L[-1]` est le dernier élément (`'F'`). `L[1:3]` prend les indices `1` et `2` (`3` exclu) → `['B', 'C']`.],
  [19], [*a*], [`L2 * 2` répète `[3]` → `[3, 3]`, puis `+` concatène `[1, 2] + [3, 3] = [1, 2, 3, 3]` (slide 37).],
  [20], [*c*], [`L.append(x)` ajoute `x` à la fin de `L` (slide 40).],
  [21], [*c*], [`d.get(cle, defaut)` renvoie `"Meknès"` sans provoquer d'erreur si la clé `"ville"` est absente (slide 50).],
  [22], [*c*], [`.copy()` crée une copie indépendante : modifier `copie` ne modifie pas `livre` (slide 53).],
  [23], [*b*], [`return` renvoie un résultat utilisable dans un calcul (`res = f(3,4)*2`), `print` ne fait qu'afficher.],
  [24], [*c*], [Si `age` n'est pas fourni à l'appel, Python utilise la valeur par défaut `50` (slide 63).],
  [25], [*b*], [`dir(math)` liste toutes les fonctions et constantes disponibles dans le module `math` (slide 71).],
  [26], [*b*], [Avec `from math import sqrt`, on appelle directement `sqrt(9)` sans préfixe `math.` (slide 68).],
  [27], [*b*], [`random.randint(a, b)` tire un entier aléatoire entre `a` et `b` *inclus* (slide 72).],
  [28], [*b*], [Un *package* est une collection/organisation de plusieurs modules Python (slide 74).],
  [29], [*b*], [Avec une seule liste, Matplotlib la prend pour `y` et génère `x = [0, 1, 2, ...]` automatiquement (slide 79).],
  [30], [*b*], [`plt.barh()` (avec `h` pour *horizontal*) trace des barres horizontales (slide 86).],
  [31], [*c*], [`plt.scatter(x, y)` trace un nuage de points (slides 88–92).],
  [32], [*b*], [`plt.legend()` affiche la légende correspondant aux paramètres `label="..."` (slide 83).],
  [33], [*b*], [`import numpy as np` est la convention standard (slide 96).],
  [34], [*b*], [`B` a *2 lignes* et *3 colonnes*, donc `B.shape` vaut `(2, 3)` (slides 97, 99).],
  [35], [*b*], [`np.arange(4)` fonctionne comme `range(4)` et produit `array([0, 1, 2, 3])` (slide 98).],
  [36], [*c*], [`T[1:3]` prend les indices `1` (`25`) et `2` (`34`) ; l'indice `3` est exclu (slide 100).],
  [37], [*a*], [Seuls `10` et `30` ont un reste nul modulo `5` (`M % 5 == 0`) → `[10 30]`.],
  [38], [*b*], [`odeint` résout les équations différentielles ordinaires ; `fsolve` résout les équations $f(x) = 0$.],
  [39], [*b*], [La signature attendue par `odeint` est toujours `def deriv(x, t):` (`x` d'abord, `t` ensuite).],
  [40], [*a*], [`np.linspace(debut, fin, N)` crée `N` points espacés uniformément, bornes incluses.],
  [41], [*b*], [Les indices valides de `[10, 20, 30]` sont `0, 1, 2` ; `L[5]` lève `IndexError`.],
  [42], [*c*], [`reshape(2, 4)` exige `8` éléments alors que `np.arange(6)` n'en contient que `6` → `ValueError`.],
  [43], [*b*], [Oublier `:` après `if`, `for`, `else` ou `def` est une erreur de syntaxe (`SyntaxError`).],
  [44], [*b*], [`f(3, 4)` renvoie `7`, puis `7 * 2 = 14` → affiche `14`.],
  [45], [*b*], [Les voyelles dans `"ecole"` présentes dans `"aeiou"` sont `'e'`, `'o'`, `'e'` → `3`.],
  [46], [*c*], [`True` et `False` sont les deux valeurs du type booléen (`bool`, slide 6).],
  [47], [*b*], [`L.pop()` sans indice retire et renvoie le dernier élément de la liste (slide 40).],
  [48], [*b*], [`17 // 5 = 3` (quotient entier) et `17 % 5 = 2` (reste de la division).],
  [49], [*b*], [`range(9, 91, 9)` génère `9, 18, ..., 90` car `91` est exclu (slides 45–46).],
  [50], [*b*], [`marker='o'` place un marqueur circulaire sur chaque point tracé (slide 84).],
)
