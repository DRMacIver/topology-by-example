---
name: Metrizable images of sequentially pseudocompact F-spaces
kind: general
concerns: {properties: [sequentially-pseudocompact, f-space, metrizable, finite]}
status: lean
lean: TopologyByExample.FSpace.finite_range
---
## Statement

Every [metrizable](../properties/metrizable.md) continuous image of a
[sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
[F-space](../properties/f-space.md) is [finite](../properties/finite.md).

## Proof

Suppose $f:X\to Y$ maps such a space continuously onto an infinite
metrizable space. Choose pairwise disjoint nonempty open sets $V_n$ in
$Y$. To do this, start with $Y$ and at each step separate two points
of the remaining infinite open set by disjoint open subsets. Keep one
infinite open subset for the next step and take the other as $V_n$.
If both are finite, take one as $V_n$ and remove it from the remaining
open set, which stays open since finite sets are closed.

Pass to a subsequence so that every neighbourhood of some $x\in X$
meets all but finitely many of the sets $f^{-1}(V_n)$. The unions
of the even and odd terms of this subsequence are disjoint cozero
sets. Indeed, each is the inverse image of an open set in a metric
space, where distance to the complement gives a defining function.
Both closures contain $x$, contrary to the F-space property.
$\blacksquare$
