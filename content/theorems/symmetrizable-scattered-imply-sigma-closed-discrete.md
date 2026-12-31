---
name: 'Closed discrete layers in scattered symmetrizable spaces'
kind: implication
hypotheses: [symmetrizable, scattered]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.Develop.Symmetrizable.closed_layers_of_scattered
---
## Statement

If $X$ is [symmetrizable](../properties/symmetrizable.md) and
[scattered](../properties/scattered.md), it is
[$\sigma$-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Every nonempty closed subspace has an isolated point. Its singleton
is a relatively open discrete subspace.
Apply the [criterion using relatively open pieces](symmetrizable-sigma-discrete-pieces.md). $\blacksquare$
