---
name: 'Compact-boundedness of uniform-height cones'
kind: transfer
operator: uniform-cone
rule: iff-all
property: compact-bounded
status: lean
lean: TopologyByExample.UniformCone.compactBounded_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$
is [compact-bounded](../properties/compact-bounded.md) if and only if
$X$ is compact-bounded.

## Proof

If $X$ is empty, the cone consists of the apex alone and both spaces
have the property. Suppose $X$ is nonempty and compact-bounded.
The compact interval $I=[0,1]$ is compact-bounded since it meets every nonempty open set in it.
The [product theorem](product-compact-bounded.md) gives the property
for $X\times I$. It passes to the cone by the continuous surjection
[collapsing the bottom](uniform-cone-compact.md) and [preservation
under continuous surjections](compact-bounded-dense-images.md).

Conversely, take the closure $F$ of the open set of points of height
greater than $1/2$. It has the property by [inheritance by regular
closed subspaces](compact-bounded-regular-closed.md). All points of $F$ have
height at least $1/2$ by continuity of height. On the positive cylinder
the projection onto $X$ is continuous, and its restriction to $F$ is
onto since $F$ contains the whole level of height $1$. Apply the same
image theorem. $\blacksquare$
