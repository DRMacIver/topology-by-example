---
name: 'The Markov Rothberger property for separable collectionwise Hausdorff nodec spaces'
kind: implication
hypotheses: [separable, collectionwise-hausdorff, nodec]
conclusion: markov-rothberger
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.cwh_markov
---
## Statement

Assume $\mathfrak b>\aleph_1$. Every separable collectionwise
Hausdorff nodec space is Markov Rothberger.

## Proof

As in the [network argument](large-bounding-separable-nodec-cwh-network.md),
the space has countable extent. Apply the
[selection theorem](large-bounding-separable-nodec-selection.md). $\blacksquare$
