---
name: A T₀ pointwise function space on a nonempty domain has a T₀ target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.t0, arg2.t0]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflectT0Space
---
## Statement

Suppose $X$ is nonempty. If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [T₀](../properties/t0.md), then $Y$ is T₀.

## Proof

Map each $y$ to the constant function with value $y$. This map is continuous
because every coordinate is the identity on $Y$. Evaluation at any fixed
point of $X$ is a continuous left inverse, so $Y$ embeds in $C_p(X,Y)$.
The property passes to subspaces. $\blacksquare$
