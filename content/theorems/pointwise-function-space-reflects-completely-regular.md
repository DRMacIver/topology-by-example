---
name: A completely regular pointwise function space on a nonempty domain has a completely regular target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.completely-regular, arg2.completely-regular]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflectCompletelyRegularSpace
---
## Statement

Suppose $X$ is nonempty. If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [completely regular](../properties/completely-regular.md), then $Y$ is completely regular.

## Proof

Map each $y$ to the constant function with value $y$. This map is continuous
because every coordinate is the identity on $Y$. Evaluation at any fixed
point of $X$ is a continuous left inverse, so $Y$ embeds in $C_p(X,Y)$.
The property passes to subspaces. $\blacksquare$
