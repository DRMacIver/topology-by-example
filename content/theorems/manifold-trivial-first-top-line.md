---
name: The top homology line when first integral homology vanishes
kind: general
concerns: {properties: [topological-manifold, compact, trivial-first-homology]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.line_of_trivialFirstHomology
---
## Statement

Let $X$ be a nonempty compact path-connected Hausdorff space locally
homeomorphic to $\mathbb R^d$ with $d\ge 2$. If $H_1(X;\mathbb Z)=0$,
then $H_d(X;F)\cong F$ for every field $F$.

## Proof

By the [orientation covering argument](compact-manifold-trivial-first-homology-top-homology.md)
the top group is nonzero. It
[embeds linearly into $F$](manifold-top-line-injection.md), so it is
one-dimensional. $\blacksquare$
