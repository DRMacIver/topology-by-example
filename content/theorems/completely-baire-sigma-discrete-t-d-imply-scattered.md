---
name: "Completely Baire σ-discrete $T_D$ spaces are scattered"
kind: implication
hypotheses: [t-d, sigma-discrete, completely-baire]
conclusion: scattered
status: lean
lean: TopologyByExample.CompletelyBaire.scattered_of_sigmaDiscrete
---
## Statement

Every [completely Baire](../properties/completely-baire.md)
[σ-discrete](../properties/sigma-discrete.md) [$T_D$](../properties/t-d.md)
space is [scattered](../properties/scattered.md).

## Proof

Every nonempty closed subspace is Baire and inherits both
σ-discreteness and $T_D$. Its [isolated points are dense](sigma-discrete-t-d-baire-imply-dense-isolated-points.md),
so it has one. Apply the [closed subspace test](scattered-closed-test.md). $\blacksquare$
