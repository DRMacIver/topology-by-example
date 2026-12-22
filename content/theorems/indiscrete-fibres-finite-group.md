---
name: Finiteness of the homeomorphism group with a finite set of nontrivial fibres
kind: general
concerns:
  properties: [artinian, t0, finite-homeomorphism-group]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.finite_group_iff
---
## Statement

Let $Y$ have finite [indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
over an [Artinian](../properties/artinian.md) [T₀](../properties/t0.md)
space $X$. Suppose only finitely many fibres contain more than one
point. Then $X$ has [finite homeomorphism group](../properties/finite-homeomorphism-group.md)
exactly when $Y$ does.

## Proof

Let $S$ be the finite set of points with nontrivial fibres. A
homeomorphism of $Y$ is determined by its induced map on $X$ and
its restriction to the finite union of fibres over $S$. The latter
is a permutation, so finiteness of the group on $X$ suffices.

Conversely suppose the homeomorphism group of $Y$ is finite. The
pointwise stabilizer of $S$ in the homeomorphism group of $X$
preserves all fibre sizes. Every member
[lifts to a homeomorphism](indiscrete-fibres-fixed-points.md), so
this stabilizer is finite. Each point of $S$ has finite orbit, since
$X$ is Artinian and T₀. Thus the stabilizer has finite index,
which proves the converse. $\blacksquare$
