---
name: A rigid shrinking weak P-space mapping openly onto the interval
kind: general
axioms: [diamond]
concerns: {properties: [rigid, shrinking, projectively-sigma-compact, hereditarily-lindelof, countable-sets-closed, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.ProjectiveFree.rigid_interval
---
## Statement

Assume [diamond](../axioms/diamond.md). There is a
[tree with marker coordinates](souslin-marker-control-of-pairs.md) $X$
with colour space $[0,1]$ whose colour map is a continuous open
surjection $X\to[0,1]$ and which has the following properties.

- $X$ is [shrinking](../properties/shrinking.md),
  [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) and
  [projectively $\sigma$-compact](../properties/projectively-sigma-compact.md),
  and [every countable set in $X$ is closed](../properties/countable-sets-closed.md),
  that is, $X$ is a weak P-space.
- $X$ is not [strongly zero-dimensional](../properties/strongly-zero-dimensional.md).
- $X$ is [rigid](../properties/rigid.md), as is every subspace
  without isolated points.
- For every subspace $S$ and continuous $f:S\to X$, the set
  $f[\{x\in S:f(x)\ne x\}]$ is countable.

## Proof

By diamond take a [binary Souslin tree reflecting pairs](diamond-binary-tree-reflecting-pairs.md).
Diamond also [implies the continuum hypothesis](diamond-implies-ch.md), so we can
use $[0,1]$ as colour space in the
[marker construction](souslin-colours-realization.md).
The resulting space has a continuous open surjection onto
the interval and all its countable sets are closed.
It is [hereditarily Lindelöf](souslin-colours-hereditarily-lindelof.md)
and Tychonoff, hence paracompact Hausdorff and shrinking.
Projective $\sigma$-compactness follows from the
[image theorem](souslin-colours-countable-images.md)
since the colour space is compact. The fibres of the endpoints
are disjoint zero sets, but every nonempty clopen set
[meets every fibre](souslin-colours-clopens.md).

Reflection gives [rigidity](souslin-marker-rigid-selfmaps.md),
[rigidity of crowded subspaces](souslin-marker-rigid-subspaces.md)
and the [image bound](souslin-marker-countable-moved-image.md). $\blacksquare$
