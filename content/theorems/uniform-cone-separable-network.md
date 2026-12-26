---
name: "Separable subspaces of a uniform cone"
kind: general
concerns:
  properties: [countable-network, separable]
status: lean
lean: TopologyByExample.UniformCone.countableNetwork_of_separable
---
## Statement

Suppose every [separable](../properties/separable.md) subspace of $X$
has a [countable network](../properties/countable-network.md).
The same holds for the [uniform-height cone](../operators/uniform-cone.md)
over $X$.

## Proof

Let $S$ be a separable subspace of the cone. Its part of positive
height is open in $S$, so the restriction of a countable dense set
is dense there. Project that part to $X$. The resulting subspace
$P$ is separable and therefore has a countable network.
Use the [product construction](uniform-cone-countable-network.md)
on $P\times(0,1]$, take traces on $S$, and add the singleton
apex if the apex belongs to $S$. $\blacksquare$
