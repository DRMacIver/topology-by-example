---
name: 'A countable network in separable collectionwise Hausdorff nodec spaces'
kind: implication
hypotheses: [separable, collectionwise-hausdorff, nodec]
conclusion: countable-network
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.cwh_network
---
## Statement

Assume $\mathfrak b>\aleph_1$. Every separable collectionwise
Hausdorff nodec space has a countable network.

## Proof

Separability gives the
[countable chain condition](separable-implies-countable-chain-condition.md),
so collectionwise Hausdorffness gives
[countable extent](collectionwise-hausdorff-countable-chain-condition-implies-countable-extent.md).
Apply the [selection and network theorem](large-bounding-separable-nodec-selection.md). $\blacksquare$
