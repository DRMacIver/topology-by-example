---
name: Pointwise convergence reflects the Pytkeev property to the target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.pytkeev, arg2.pytkeev]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.reflect_pytkeev
---
## Statement

Let $X$ be nonempty. If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [Pytkeev property](../properties/pytkeev.md),
then so does $Y$.

## Proof

The constant functions form a copy of $Y$. Indeed, sending a point
to its constant function is continuous at every coordinate, and
evaluation at any fixed point of $X$ is a continuous left inverse.
Apply [heredity](pytkeev-subspaces.md). $\blacksquare$
