---
name: 'Weak compact-boundedness of uniform-height cones'
kind: transfer
operator: uniform-cone
rule: iff-all
property: weakly-compact-bounded
status: lean
lean: TopologyByExample.UniformCone.weaklyCompactBounded_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$
is [weakly compact-bounded](../properties/weakly-compact-bounded.md) if and only if
$X$ is weakly compact-bounded.

## Proof

If $X$ is empty, the cone consists of the apex alone and both spaces
have the property. Suppose $X$ is nonempty and weakly compact-bounded.
The compact interval $I=[0,1]$ is weakly compact-bounded since it meets every nonempty open set in it.
The [product theorem](product-weakly-compact-bounded.md) gives the property
for $X\times I$. It passes to the cone by the continuous surjection
[collapsing the bottom](uniform-cone-compact.md) and [preservation
under continuous surjections](weakly-compact-bounded-dense-images.md).

Conversely, take the closure $F$ of the open set of points of height
greater than $1/2$. It has the property by [inheritance by regular
closed subspaces](weakly-compact-bounded-regular-closed.md). All points of $F$ have
height at least $1/2$ by continuity of height. On the positive cylinder
the projection onto $X$ is continuous, and its restriction to $F$ is
onto since $F$ contains the whole level of height $1$. Apply the same
image theorem. $\blacksquare$
