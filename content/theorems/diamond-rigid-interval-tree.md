---
name: A rigid shrinking weak P-space mapping openly onto the interval
kind: general
concerns: {properties: [rigid, shrinking, projectively-sigma-compact, hereditarily-lindelof, countable-sets-closed, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.ProjectiveFree.rigid_interval
---
## Statement

Assume [diamond](../axioms/diamond.md). There is a shrinking,
hereditarily Lindelöf weak P-space $X$ which is projectively
$\sigma$-compact and fails strong zero-dimensionality.
The space is rigid, as is every subspace without isolated
points. For any subspace $S$ and continuous $f:S\to X$ the
image of the set of points moved by $f$ is countable.

## Proof

By diamond take a [binary Souslin tree reflecting pairs](diamond-binary-tree-reflecting-pairs.md).
Diamond also implies the continuum hypothesis, so we can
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
