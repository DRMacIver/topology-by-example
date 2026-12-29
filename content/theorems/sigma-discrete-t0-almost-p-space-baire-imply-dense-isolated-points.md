---
name: 'Dense isolated points in σ-discrete $T_0$ Baire almost P-spaces'
kind: implication
hypotheses: [sigma-discrete, t0, almost-p-space, baire]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.dense_isolated_of_almostP
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md)
[$T_0$](../properties/t0.md)
[almost P-space](../properties/almost-p-space.md) that is
[Baire](../properties/baire.md) has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

Each nonempty open set is nonmeagre, so it contains a point in the
[interior of its own closure](sigma-discrete-nonmeagre-point-closure.md).
This is a [$G_\delta$ point](sigma-discrete-t0-point-closure-gdelta.md).
Its singleton has nonempty interior by the almost P property,
so the point is isolated. $\blacksquare$
