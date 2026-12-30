---
name: 'The γ property for separable collectionwise Hausdorff nodec spaces'
kind: implication
hypotheses: [separable, collectionwise-hausdorff, nodec]
conclusion: gamma-space
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.cwh_gamma
---
## Statement

Assume $\mathfrak b>\aleph_1$. Every separable collectionwise
Hausdorff nodec space is a $\gamma$-space.

## Proof

As in the [network argument](large-bounding-separable-nodec-cwh-network.md),
the space has countable extent. Apply the
[selection theorem](large-bounding-separable-nodec-selection.md). $\blacksquare$
