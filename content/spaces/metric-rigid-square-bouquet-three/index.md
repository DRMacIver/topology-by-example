---
name: Metric bouquet with three rigid squares at each height
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RepeatedBouquet.Uniform.Space 3
  module: TopologyByExample.Spaces.RigidGapUniform
forms:
  subject: the metric bouquet with three rigid squares at each height
---
## Definition

Let $K$ be the [rigid square](../rigid-square/index.md) and $p(t)$ the point
$(0,t)$ on the left edge of its base square. For each $t \in [0,1]$, take
three copies of $K$ and identify the marked points $p(t)$ of all the
copies at all heights to one point $o$.

Choose a compatible metric on $K$. As in the
[metric bouquet of rigid squares](../rigid-square-bouquet/index.md),
use the uniform metric on functions to $K$, now with coordinates
$(t,j)$ for $j=1,\ldots,3$. The centre $o$ has value $p(t)$ at
every $(t,j)$. In the copy indexed by $(t,j)$ only this coordinate may vary.

## Description

The bouquet is [connected](connected.md) and [nonseparable](separable.md).
Its homeomorphisms [permute the copies independently at each height](torsion-homeomorphism-group.md).
