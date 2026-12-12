---
name: A functionally Hausdorff pointwise function space on a nonempty domain has a functionally Hausdorff target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.functionally-hausdorff, arg2.functionally-hausdorff]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflectFunctionallyHausdorffSpace
---
## Statement

Suppose $X$ is nonempty. If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [functionally Hausdorff](../properties/functionally-hausdorff.md), then $Y$ is functionally Hausdorff.

## Proof

Map each $y$ to the constant function with value $y$. This map is continuous
because every coordinate is the identity on $Y$. Evaluation at any fixed
point of $X$ is a continuous left inverse, so $Y$ embeds in $C_p(X,Y)$.
The property passes to subspaces. $\blacksquare$
