---
name: 'Total countable compactness of uniform-height cones'
kind: transfer
operator: uniform-cone
rule: iff-all
property: totally-countably-compact
status: lean
lean: TopologyByExample.UniformCone.totallyCountablyCompact_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$
is [totally countably compact](../properties/totally-countably-compact.md) if and only if
$X$ is totally countably compact.

## Proof

If $X$ is empty, the cone consists of the apex alone and both spaces
have the property. Suppose $X$ is nonempty and totally countably compact.
The interval $I=[0,1]$ is sequentially compact, hence totally countably compact.
The [product theorem](product-totally-countably-compact.md) gives the property
for $X\times I$. It passes to the cone by the continuous surjection
[collapsing the bottom](uniform-cone-compact.md) and [preservation
under continuous surjections](totally-countably-compact-continuous-images.md).

Conversely, $X$ embeds as the closed subspace of height $1$ in the cone.
A closed embedding is proper, so use [preservation under proper
preimages](totally-countably-compact-proper-preimages.md). $\blacksquare$
