---
name: 'Countable-dimensional door spaces are $\sigma$-discrete'
kind: implication
hypotheses: [door, countable-dimensional]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.DoorSpace.sigmaDiscrete_of_countableDimensional
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[door space](../properties/door.md) is
[$\sigma$-discrete](../properties/sigma-discrete.md).

## Proof

Each zero-dimensional subspace is itself a door space, since an open
or closed set remains open or closed on restriction. Suppose it has
distinct nonisolated points $x,y$. The singleton $\{y\}$ is closed,
so some clopen neighbourhood $U$ of $x$ omits $y$. The set
$\{x\}\cup(U^c\setminus\{y\})$ cannot be open, since intersecting
it with $U$ would isolate $x$. Its complement cannot be open either,
since intersecting that complement with $U^c$ would isolate $y$.

Thus each zero-dimensional subspace splits into its isolated points
and at most one other point. A countable cover by such subspaces
gives a countable cover by discrete sets. $\blacksquare$
