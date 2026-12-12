---
value: false
status: lean
lean: TopologyByExample.IndiscreteIrrationalExtension.not_locallyPseudoMetrizable
---
Write $D$ for $\mathbb R\setminus\mathbb Q$, the dense set adjoined as an open set.
Each neighbourhood of a point outside $D$ contains a Euclidean
open interval $I$ about it. Suppose the neighbourhood is
pseudometrizable. Then $I$ in the extension topology is regular.

Take $y \in I \cap D$. Regularity gives a closed neighbourhood of
$y$ in $I$ contained in $I \cap D$. It contains $J \cap D$ for
some open interval $J \subseteq I$ about $y$. Every point of
$J \setminus D$ lies in the closure of this trace, since at these
points the neighbourhoods are Euclidean. Such points exist by
density of the complement of $D$, a contradiction. $\blacksquare$
