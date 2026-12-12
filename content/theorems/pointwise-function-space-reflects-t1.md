---
name: A T₁ pointwise function space on a nonempty domain has a T₁ target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.t1, arg2.t1]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflectT1Space
---
## Statement

Suppose $X$ is nonempty. If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [T₁](../properties/t1.md), then $Y$ is T₁.

## Proof

Map each $y$ to the constant function with value $y$. This map is continuous
because every coordinate is the identity on $Y$. Evaluation at any fixed
point of $X$ is a continuous left inverse, so $Y$ embeds in $C_p(X,Y)$.
The property passes to subspaces. $\blacksquare$
