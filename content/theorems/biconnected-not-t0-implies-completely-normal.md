---
name: Biconnected spaces that are not T₀ are completely normal
kind: implication
hypotheses: [biconnected, ~t0]
conclusion: completely-normal
status: lean
lean: TopologyByExample.completelyNormalSpace_of_biconnected_not_t0
---
## Statement

Every [biconnected](../properties/biconnected.md) space that is not
[T₀](../properties/t0.md) is [completely normal](../properties/completely-normal.md).

## Proof

Such a space has [at most three points](biconnected-not-t0-three-point-bound.md),
and two distinct points belong to exactly the same open sets. There are therefore
at most two classes of topologically indistinguishable points.

Let $S,T$ be separated sets: $\overline S\cap T=S\cap\overline T=\emptyset$.
If either is empty, disjoint open neighbourhoods are immediate. Otherwise choose
$x\in S$ and $y\in T$. These points cannot be topologically indistinguishable,
since then $y\in\overline S$. Every point is indistinguishable from either $x$
or $y$, so it belongs to $\overline S$ or $\overline T$. Hence
$X\setminus\overline T$ and $X\setminus\overline S$ are disjoint open
neighbourhoods of $S$ and $T$. $\blacksquare$
