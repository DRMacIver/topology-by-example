---
name: 'If $\mathfrak b>\aleph_1$, separable collectionwise Hausdorff nodec spaces have countable networks'
kind: implication
hypotheses: [separable, collectionwise-hausdorff, nodec]
conclusion: countable-network
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.cwh_network
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [separable](../properties/separable.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[nodec](../properties/nodec.md) space has a [countable network](../properties/countable-network.md).

## Proof

Separability gives the
[countable chain condition](separable-implies-countable-chain-condition.md),
so collectionwise Hausdorffness gives
[countable extent](collectionwise-hausdorff-countable-chain-condition-implies-countable-extent.md).
Apply the [selection and network theorem](large-bounding-separable-nodec-selection.md). $\blacksquare$
