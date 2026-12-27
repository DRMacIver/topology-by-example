---
name: 'Selective sequential pseudocompactness of uniform-height cones'
kind: transfer
operator: uniform-cone
rule: iff-all
property: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.UniformCone.selectivelySequentiallyPseudocompact_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md) if and only if
$X$ is selectively sequentially pseudocompact.

## Proof

If $X$ is empty, the cone consists of the apex alone and both spaces
have the property. Suppose $X$ is nonempty and selectively sequentially pseudocompact.
The interval $I=[0,1]$ is sequentially compact. Picking one point from each open set already gives a sequence with a convergent subsequence.
The [product theorem](product-selectively-sequentially-pseudocompact.md) gives the property
for $X\times I$. It passes to the cone by the continuous surjection
[collapsing the bottom](uniform-cone-compact.md) and [preservation
under continuous surjections](selectively-sequentially-pseudocompact-dense-images.md).

Conversely, take the closure $F$ of the open set of points of height
greater than $1/2$. It has the property by [inheritance by regular
closed subspaces](selectively-sequentially-pseudocompact-regular-closed.md). All points of $F$ have
height at least $1/2$ by continuity of height. On the positive cylinder
the projection onto $X$ is continuous, and its restriction to $F$ is
onto since $F$ contains the whole level of height $1$. Apply the same
image theorem. $\blacksquare$
