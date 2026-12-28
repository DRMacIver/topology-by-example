---
name: Locally separable submaximal spaces are σ-discrete
kind: implication
hypotheses: [submaximal, locally-separable]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SubmaximalSpace.sigmaDiscrete_of_locallySeparable
---
## Statement

Every [locally separable](../properties/locally-separable.md)
[submaximal](../properties/submaximal.md) space is
[σ-discrete](../properties/sigma-discrete.md).

## Proof

Every separable neighbourhood is [submaximal](subspace-submaximal.md),
hence [σ-discrete](separable-submaximal-imply-sigma-discrete.md).
The [local criterion](submaximal-local-sigma-discreteness.md) gives the
conclusion. $\blacksquare$
