---
name: 'Isolated singletons form a σ-locally finite $\pi$-base in a $G_\delta$ space when the isolated points are dense'
kind: implication
hypotheses: [gdelta-space, dense-isolated-points]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.DenseIsolatedPoints.sigmaLocallyFinitePiBase
---
## Statement

A [$G_\delta$ space](../properties/gdelta-space.md) with
[dense isolated points](../properties/dense-isolated-points.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

The set of isolated points is open, so it is a countable
union of closed sets $F_n$. For each $n$ the singletons
of $F_n$ form a locally finite family. Points outside $F_n$
have a neighbourhood missing $F_n$, while each point in
$F_n$ has its singleton as a neighbourhood.

All these singletons are open, and every nonempty open set
contains one by density of the isolated points. $\blacksquare$
