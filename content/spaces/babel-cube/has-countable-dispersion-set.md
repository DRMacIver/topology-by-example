---
value: false
status: lean
lean: TopologyByExample.BabelCube.not_hasCountableDispersionSet
---
Let $J$ be the factor homeomorphic to the indiscrete space on two points $a \neq b$, and let
$D \subseteq \mathcal{B}$ be countable. Let $f : \mathcal{B} \to \mathcal{B}$ set the
$J$-coordinate to $a$. A point is determined by its image under $f$ together with its
$J$-coordinate, and $\mathcal{B}$ [has cardinality $\mathfrak{c}$](cardinality-c.md), so the image
of $f$ is uncountable, while $f(D)$ is countable. Choose $w$ with $f(w) \notin f(D)$, and let $w'$
be $f(w)$ with its $J$-coordinate changed to $b$. Then $f(w') = f(w)$, so neither $f(w)$ nor $w'$
lies in $D$. The two points differ only in a coordinate in which they cannot be separated by open
sets, so every open set contains both or neither, and $\{f(w), w'\}$ is a connected two-point
subset of $\mathcal{B} \setminus D$. So $\mathcal{B} \setminus D$ is not totally disconnected.
$\blacksquare$
