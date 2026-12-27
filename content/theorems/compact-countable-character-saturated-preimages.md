---
name: Outer bases for saturated preimages with finite exceptions
kind: general
concerns:
  properties: [countable-type, pointwise-countable-type]
status: lean
lean: TopologyByExample.nhdsSet_preimage_saturation
---
## Statement

Let $p\colon Y\to X$ be continuous. Suppose each open neighbourhood $W$
of a fibre $p^{-1}(x)$ contains $p^{-1}(U)$ apart from finitely many
points, for some neighbourhood $U$ of $x$.
Write $S(K)$ for the intersection of the open sets containing $K\subseteq X$.
Then preimages of an outer base at $K$ form an outer base at $p^{-1}(S(K))$.

## Proof

The preimages are open and contain $p^{-1}(S(K))$. Let $W$ be any
open set containing $p^{-1}(S(K))$. At each $x\in K$, take $U$ as
in the hypothesis. For each of the finitely many points in
$p^{-1}(U)\setminus W$ its projection lies outside $S(K)$, so there is
an open neighbourhood of $K$ missing that projection.
Intersect $U$ with these finitely many neighbourhoods and take the
interior. The result still contains $x$, and its preimage lies in $W$.
The union over $x\in K$ contains a member of the outer base at $K$,
whose preimage therefore lies in $W$. $\blacksquare$
