---
name: Completely Baire σ-discrete spaces are strongly Choquet
kind: implication
hypotheses: [completely-baire, sigma-discrete]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.CompletelyBaire.stronglyChoquet_of_sigmaDiscrete
---
## Statement

Every [completely Baire](../properties/completely-baire.md)
[σ-discrete](../properties/sigma-discrete.md) space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

Each nonempty closed subspace contains a
[nonempty relatively open set with a generic point](completely-baire-sigma-discrete-open-generic.md).
This gives a [winning strategy](strong-choquet-open-generic-criterion.md)
for the second player. $\blacksquare$
