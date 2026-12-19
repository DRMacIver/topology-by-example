---
name: Compact pointwise convergence on totally separated domains
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.totally-separated, ~arg2.t2, ~result.compact, arg1.discrete, arg2.subsingleton]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.discrete_of_compact_of_totallySeparated
---
## Statement

Let $X$ be [totally separated](../properties/totally-separated.md)
and $Y$ [Hausdorff](../properties/t2.md) with at least two points.
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [compact](../properties/compact.md), then $X$ is
[discrete](../properties/discrete.md).

## Proof

By [clopen interpolation](pointwise-function-space-dense-clopen.md),
$C_p(X,Y)$ is dense in $Y^X$. Compactness makes it closed in this
Hausdorff product, so every function $X\to Y$ is continuous. Given
$x\in X$, choose distinct $a,b\in Y$ and take the map with value $a$
at $x$ and $b$ everywhere else. The inverse image of $Y\setminus\{b\}$
shows that $\{x\}$ is open. $\blacksquare$
