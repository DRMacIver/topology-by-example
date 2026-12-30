---
name: Vanishing Euler characteristic in finite-dimensional meta-Lindelöf H-spaces with the D-space property
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, finite-dimensional, meta-lindelof, van-douwen-d-space]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.points
lean_proof: "TopologyByExample.HSpaceEuler.points h1 h4 (TopologyByExample.Escape.kernel_points h7)"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[finite dimension](../properties/finite-dimensional.md).
Suppose $X$ is [meta-Lindelöf](../properties/meta-lindelof.md)
and is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

In finite dimension the D-space property gives
[compact point closures](finite-dimensional-compact-point-closures.md).

A finite family of singular simplices gives a continuous map
from the disjoint union of their domains, a compact second countable
space. For a bound $d$ on the dimension, the
[refinement with compact point closures](finite-dimension-compact-points-refinement.md)
covers the union of their images with multiplicity at most $(d+1)(d+2)$.
The [criterion for H-spaces](h-space-euler-bounded-refinements.md)
therefore applies. $\blacksquare$
