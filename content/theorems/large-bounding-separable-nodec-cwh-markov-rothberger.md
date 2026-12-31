---
name: 'If $\mathfrak b>\aleph_1$, separable collectionwise Hausdorff nodec spaces are Markov Rothberger'
kind: implication
hypotheses: [separable, collectionwise-hausdorff, nodec]
conclusion: markov-rothberger
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.cwh_markov
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [separable](../properties/separable.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[nodec](../properties/nodec.md) space is [Markov Rothberger](../properties/markov-rothberger.md).

## Proof

As in the [network argument](large-bounding-separable-nodec-cwh-network.md),
the space has countable extent. Apply the
[selection theorem](large-bounding-separable-nodec-selection.md). $\blacksquare$
