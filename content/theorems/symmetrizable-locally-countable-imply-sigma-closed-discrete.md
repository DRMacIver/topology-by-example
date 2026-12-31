---
name: 'Closed discrete layers in locally countable symmetrizable spaces'
kind: implication
hypotheses: [symmetrizable, locally-countable]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.Develop.Symmetrizable.closed_layers_of_locallyCountable
---
## Statement

If $X$ is [symmetrizable](../properties/symmetrizable.md) and
[locally countable](../properties/locally-countable.md), it is
[$\sigma$-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

In a nonempty closed subspace choose a point and intersect the
subspace with a countable open neighbourhood of the point. This
gives a nonempty relatively open subspace covered by countably many
singletons.
Apply the [criterion using relatively open pieces](symmetrizable-sigma-discrete-pieces.md). $\blacksquare$
