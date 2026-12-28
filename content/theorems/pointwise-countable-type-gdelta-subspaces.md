---
name: Pointwise countable type in $G_\delta$ subspaces
kind: general
concerns:
  properties: [regular, t2, pointwise-countable-type]
status: lean
lean: TopologyByExample.PointwiseCountableType.gδ
---
## Statement

Every $G_\delta$ subspace of a [regular](../properties/regular.md)
[Hausdorff](../properties/t2.md) space
[of pointwise countable type](../properties/pointwise-countable-type.md)
is of pointwise countable type.

## Proof

For any point $x$ of the subspace choose a compact set $L$ containing
$x$ with countable character in the ambient space. Apply the
[shrinking argument for countable type](countable-type-gdelta-subspaces.md)
with $K=\{x\}$. Once $L$ is chosen the argument uses only regularity,
Hausdorffness and the $G_\delta$ condition. It gives a compact set
containing $x$ with countable character in the subspace. $\blacksquare$
