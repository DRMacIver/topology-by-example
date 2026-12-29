---
name: 'An isolated point in a σ-discrete $T_0$ almost P-space of second category'
kind: implication
hypotheses: [sigma-discrete, t0, almost-p-space, second-category]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.isolated_of_almostP
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md)
[$T_0$](../properties/t0.md)
[almost P-space](../properties/almost-p-space.md) of
[second category](../properties/second-category.md) has an
[isolated point](../properties/has-isolated-point.md).

## Proof

The space is nonmeagre, so some point lies in the
[interior of its own closure](sigma-discrete-nonmeagre-point-closure.md).
It is a [$G_\delta$ point](sigma-discrete-t0-point-closure-gdelta.md).
By the almost P property its singleton has nonempty interior and
is therefore open. $\blacksquare$
