---
value: false
status: lean
lean: TopologyByExample.BabelCube.not_hasCountableDispersionSet
---
Let $J$ be the factor homeomorphic to the Sierpiński space on $\{0, 1\}$, whose open sets are
$\emptyset$, $\{1\}$ and $\{0, 1\}$; it is a finite T₀ space. Let $D \subseteq \mathcal{B}$ be
countable, and let $f : \mathcal{B} \to \mathcal{B}$ set the $J$-coordinate to $0$. A point is
determined by its image under $f$ together with its $J$-coordinate, and $\mathcal{B}$
[has cardinality $\mathfrak{c}$](cardinality-c.md), so the image of $f$ is uncountable, while
$f(D)$ is countable. Choose $w$ with $f(w) \notin f(D)$, and let $w'$ be $f(w)$ with its
$J$-coordinate changed to $1$. Then $f(f(w)) = f(w') = f(w)$, so neither $f(w)$ nor $w'$ lies in
$D$. The two points differ only in the $J$-coordinate, and every open set of $J$ containing $0$
contains $1$, so every basic open set containing $f(w)$ contains $w'$, and hence so does every
open set containing $f(w)$. So $\{f(w), w'\}$ is not the union of two disjoint nonempty sets open
in it, since the one containing $f(w)$ would also contain $w'$: it is a connected subset of
$\mathcal{B} \setminus D$ with two points, and $\mathcal{B} \setminus D$ is not totally
disconnected. $\blacksquare$
