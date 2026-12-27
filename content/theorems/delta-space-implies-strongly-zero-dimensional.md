---
name: Gerlits–Nagy δ-spaces are strongly zero-dimensional
kind: implication
hypotheses: [delta-space]
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.stronglyZeroDimensional
---
## Statement

Every space with the [Gerlits–Nagy δ property](../properties/delta-space.md)
is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

For a continuous function $f:X\to\mathbb R$, the subspace $f(X)$
[inherits the δ property](gerlits-nagy-delta-image.md).
It is metrizable, hence metacompact, so it
[is Rothberger](delta-space-metacompact-implies-rothberger.md).
The [interval argument](rothberger-implies-strongly-zero-dimensional.md)
applied to the inclusion $f(X)\to\mathbb R$ shows that $f(X)$ misses
some point of $[0,5]$. The
[interval omission criterion](strongly-zero-dimensional-from-interval-omission.md)
now gives the required clopen separators on $X$. $\blacksquare$
