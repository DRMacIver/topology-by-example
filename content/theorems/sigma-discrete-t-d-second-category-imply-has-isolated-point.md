---
name: "Isolated points in second-category σ-discrete $T_D$ spaces"
kind: implication
hypotheses: [sigma-discrete, t-d, second-category]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.isolated
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md) [$T_D$](../properties/t-d.md) space of
[second category](../properties/second-category.md)
has an [isolated point](../properties/has-isolated-point.md).

## Proof

The [nonisolated part is meagre](sigma-discrete-t-d-nonisolated-meagre.md),
so it cannot be the whole space. $\blacksquare$
