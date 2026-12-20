---
name: Reflection of countable dense homogeneity to a hyperconnected Noetherian factor
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.hyperconnected, ~arg1.t1, ~arg1.noetherian, ~arg1.uniquely-homogeneous, ~arg2.t2, ~arg2.connected, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
status: lean
lean: TopologyByExample.HomeoGroups.HyperconnectedProduct.cdh
lean_proof: "fun _ _ _ _ _ _ _ _ ↦ TopologyByExample.HomeoGroups.HyperconnectedProduct.cdh (Y := Y)"
---
## Statement

Let $X$ be a nonempty [uniquely homogeneous](../properties/uniquely-homogeneous.md)
[hyperconnected](../properties/hyperconnected.md) [Noetherian](../properties/noetherian.md)
[T₁](../properties/t1.md) space. Let $Y$ be a nonempty
[separable](../properties/separable.md) [connected](../properties/connected.md)
[Hausdorff](../properties/t2.md) space.
If $X\times Y$ is [countable dense homogeneous](../properties/countable-dense-homogeneous.md),
then so is $X$.

## Proof

Take a countable dense subset $D$ of $Y$. For countable dense subsets
$A,B$ of $X$, the products $A\times D$ and $B\times D$ are countable
and dense in $X\times Y$. A homeomorphism carrying the first onto the
second [acts separately on the coordinates](product-hyperconnected-uniquely-homogeneous.md).
Projecting onto $X$ gives a homeomorphism carrying $A$ onto $B$,
since $D$ is nonempty. $\blacksquare$
