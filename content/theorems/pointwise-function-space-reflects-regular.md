---
name: A regular pointwise function space on a nonempty domain has a regular target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.regular, arg2.regular]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflectRegularSpace
---
## Statement

Suppose $X$ is nonempty. If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [regular](../properties/regular.md), then $Y$ is regular.

## Proof

Map each $y$ to the constant function with value $y$. This map is continuous
because every coordinate is the identity on $Y$. Evaluation at any fixed
point of $X$ is a continuous left inverse, so $Y$ embeds in $C_p(X,Y)$.
The property passes to subspaces. $\blacksquare$
