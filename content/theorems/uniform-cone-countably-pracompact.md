---
name: 'Countable pracompactness of uniform-height cones'
kind: transfer
operator: uniform-cone
rule: iff-all
property: countably-pracompact
status: lean
lean: TopologyByExample.UniformCone.countablyPracompact_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$
is [countably pracompact](../properties/countably-pracompact.md) if and only if
$X$ is countably pracompact.

## Proof

If $X$ is empty, the cone consists of the apex alone and both spaces
have the property. Suppose $X$ is nonempty and countably pracompact.
Since $I=[0,1]$ is sequentially compact, it is totally countably compact.
The [product theorem](product-countably-pracompact-totally-countably-compact.md) gives the property
for $X\times I$. It passes to the cone by the continuous surjection
[collapsing the bottom](uniform-cone-compact.md) and [preservation
under continuous surjections](countably-pracompact-dense-images.md).

Conversely, take the closure $F$ of the open set of points of height
greater than $1/2$. It has the property by [inheritance by regular
closed subspaces](countably-pracompact-regular-closed.md). All points of $F$ have
height at least $1/2$ by continuity of height. On the positive cylinder
the projection onto $X$ is continuous, and its restriction to $F$ is
onto since $F$ contains the whole level of height $1$. Apply the same
image theorem. $\blacksquare$
