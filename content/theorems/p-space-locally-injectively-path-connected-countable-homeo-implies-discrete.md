---
name: Locally injectively path connected P-spaces with a countable homeomorphism group are discrete
kind: implication
hypotheses: [p-space, locally-injectively-path-connected, countable-homeomorphism-group]
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.discrete_of_pSpace_localInjectivePaths_countableHomeo
---
## Statement

Every [locally injectively path connected](../properties/locally-injectively-path-connected.md)
[P-space](../properties/p-space.md) with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [discrete](../properties/discrete.md).

## Proof

The [injective path obstruction](p-space-injectively-path-connected-countable-homeo-implies-subsingleton.md)
shows that the ambient space admits no continuous injection from the
unit interval. Each point has an open injectively path connected
neighbourhood. Any two distinct points in it would give such an
injection by composing a path with the inclusion. Thus every singleton
is open. $\blacksquare$
