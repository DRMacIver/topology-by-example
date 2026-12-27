---
name: 'Feeble compactness of uniform-height cones'
kind: transfer
operator: uniform-cone
rule: iff-all
property: feebly-compact
status: lean
lean: TopologyByExample.UniformCone.feeblyCompact_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$
is [feebly compact](../properties/feebly-compact.md) if and only if
$X$ is feebly compact.

## Proof

If $X$ is empty, the cone consists of the apex alone and both spaces
have the property. Suppose $X$ is nonempty and feebly compact.
The interval $I=[0,1]$ is compact and hence quasi-H-closed.
The [product theorem](product-feebly-compact-quasi-h-closed.md) gives the property
for $X\times I$. It passes to the cone by the continuous surjection
[collapsing the bottom](uniform-cone-compact.md) and [preservation
under continuous surjections](feebly-compact-dense-images.md).

Conversely, take the closure $F$ of the open set of points of height
greater than $1/2$. It has the property by [inheritance by regular
closed subspaces](feebly-compact-regular-closed.md). All points of $F$ have
height at least $1/2$ by continuity of height. On the positive cylinder
the projection onto $X$ is continuous, and its restriction to $F$ is
onto since $F$ contains the whole level of height $1$. Apply the same
image theorem. $\blacksquare$
