---
name: 'Closed discrete layers in σ-discrete symmetrizable spaces'
kind: implication
hypotheses: [symmetrizable, sigma-discrete]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.Develop.Symmetrizable.closed_layers
---
## Statement

If $X$ is [symmetrizable](../properties/symmetrizable.md) and
[$\sigma$-discrete](../properties/sigma-discrete.md), it is
[$\sigma$-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Every nonempty closed subspace is itself $\sigma$-discrete by
restriction of the discrete layers. It is open in itself.
Apply the [criterion using relatively open pieces](symmetrizable-sigma-discrete-pieces.md). $\blacksquare$
