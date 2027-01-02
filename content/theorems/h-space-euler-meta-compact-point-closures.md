---
name: 'Vanishing Euler characteristic in finite-dimensional meta-Lindelöf H-spaces with compact point closures'
kind: implication
hypotheses: [compact-point-closures, finite-dimensional, meta-lindelof, path-connected, h-space, semilocally-contractible, '~rationally-acyclic']
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.points
lean_proof: >-
  TopologyByExample.HSpaceEuler.points h6 h7 h1
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) with
[compact point closures](../properties/compact-point-closures.md).
Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md)
and [meta-Lindelöf](../properties/meta-lindelof.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

The union of the images of finitely many singular simplices is the
image of a compact second countable space, namely the disjoint union
of their domains. If $\dim X\le d$, the
[refinement theorem](finite-dimension-compact-points-refinement.md)
gives multiplicity at most $(d+1)(d+2)$ over each such image.
This is a uniform bound, so the
[Euler characteristic criterion](h-space-euler-bounded-refinements.md)
applies. $\blacksquare$
