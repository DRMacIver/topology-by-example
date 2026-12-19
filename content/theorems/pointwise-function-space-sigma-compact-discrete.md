---
name: σ-compactness on an infinite discrete domain forces a compact target
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.discrete, ~result.sigma-compact, arg1.finite, arg2.compact]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.finite_or_compact_of_discrete_sigmaCompact
---
## Statement

Let $X$ be an infinite [discrete](../properties/discrete.md) space.
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [σ-compact](../properties/sigma-compact.md), then
$Y$ is [compact](../properties/compact.md).

## Proof

Take compact sets $K_n$ covering $C_p(X,Y)$ and choose distinct
points $x_n\in X$. The set of values $f(x_n)$ for $f\in K_n$ is
compact by continuity of evaluation. If $Y$ were noncompact, for
each $n$ we could choose $y_n$ outside this set.

Define $g(x_n)=y_n$ and set $g(x)=y_0$ elsewhere. Since $X$ is
discrete, $g$ is continuous. Yet it misses every $K_n$, contrary to
the covering property. $\blacksquare$
