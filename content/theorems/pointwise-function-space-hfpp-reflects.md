---
name: The homeomorphism fixed-point property passes from a pointwise function space to its target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.homeomorphism-fixed-point-property, arg2.homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflectHFPP
---
## Statement

Let $X$ be nonempty. If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md),
then so does $Y$.

## Proof

For a homeomorphism $h$ of $Y$, send each $f$ to $h\circ f$. This map and its
inverse are continuous because evaluation at any point amounts to applying
$h$ or $h^{-1}$ to the value there. Take a fixed function $f$. For any
$x\in X$, the point $f(x)$ is fixed by $h$. $\blacksquare$
