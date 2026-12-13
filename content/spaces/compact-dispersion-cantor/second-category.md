---
value: true
status: lean
lean: TopologyByExample.MainClosures.compactDispersionCantor_not_isMeagre_univ
---
## Proof

The quotient map $g : C \times C \to X$ from the compact metrisable (hence Baire) product $C \times C$ sends every basic open set $A \times B$ onto a set with non-empty interior in $X$: if $B$ contains a cylinder set on which $g$ takes all values in an open interval $(a, b)$, then $q(\{(x, y) : x \in A,\ g(y) \in (a, b)\})$ is a non-empty open subset of $X$ inside $g(A \times B)$. Thus preimages of nowhere dense subsets of $X$ are nowhere dense in $C \times C$, so $X$ cannot be a countable union of nowhere dense sets. $\blacksquare$
