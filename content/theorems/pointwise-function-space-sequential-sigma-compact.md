---
name: Compact generation and sequentiality on a σ-compact domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.sigma-compact, ~arg2.metrizable, ~result.k2-space, result.sequential]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.sequential_of_sigmaCompact
---
## Statement

If $X$ is [σ-compact](../properties/sigma-compact.md), $Y$ is
[metrizable](../properties/metrizable.md) and the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [compactly generated](../properties/k2-space.md), then
$C_p(X,Y)$ is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed in $C_p(X,Y)$ and let $p$ be a continuous
map into this space from a compact Hausdorff space. The image of $p$
is [Fréchet–Urysohn](compact-subsets-pointwise-sigma-compact.md).
Consequently $A$ meets the image in a relatively closed set, so $p^{-1}(A)$
is closed. Compact generation gives closedness of $A$. $\blacksquare$
