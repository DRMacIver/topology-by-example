---
name: Baire cofinite spaces are completely Baire
kind: implication
hypotheses: [has-cofinite-topology, baire]
conclusion: completely-baire
status: lean
lean: TopologyByExample.HasCofiniteTopology.completelyBaire
---
## Statement

Every [Baire space](../properties/baire.md) with the
[cofinite topology](../properties/has-cofinite-topology.md)
is [completely Baire](../properties/completely-baire.md).

## Proof

Every proper closed subspace is finite, hence
[Baire](finitely-many-open-sets-implies-baire.md).
The whole space is Baire by hypothesis. $\blacksquare$
