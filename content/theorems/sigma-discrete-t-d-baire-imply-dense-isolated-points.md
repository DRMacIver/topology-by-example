---
name: "Dense isolated points in Baire σ-discrete $T_D$ spaces"
kind: implication
hypotheses: [sigma-discrete, t-d, baire]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.dense_isolated
---
## Statement

Every [Baire](../properties/baire.md) [σ-discrete](../properties/sigma-discrete.md) [$T_D$](../properties/t-d.md) space
has a [dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

A nonempty open set cannot lie in the
[meagre set of nonisolated points](sigma-discrete-t-d-nonisolated-meagre.md). $\blacksquare$
