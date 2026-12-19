---
name: Three countability tests using the clopen image
kind: general
concerns:
  properties: [first-countable, countable, countable-network, gdelta-points, separable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.bool_countability_tests
---
## Statement

For any space $X$ let $Q=Q(X)$ be its
[clopen image](pointwise-function-space-clopen-image.md) and put
$E=C_p(X,2)$, where $2$ is the [discrete two-point space](../spaces/finite-discrete/index.md).

* $E$ is [first countable](../properties/first-countable.md) if and
  only if $Q$ is [countable](../properties/countable.md).
* $E$ has a [countable network](../properties/countable-network.md)
  if and only if $Q$ does.
* Every point of $E$ is a [$G_\delta$ point](../properties/gdelta-points.md)
  if and only if $Q$ is [separable](../properties/separable.md).

## Proof

By [pullback](pointwise-function-space-clopen-image.md), $E$ is
homeomorphic to $C_p(Q,2)$. The space $Q$ is zero-dimensional and
Hausdorff, hence [totally separated](zero-dimensional-t0-implies-totally-separated.md).

The first test follows from
[first countability on countable domains](pointwise-function-space-first-countable.md)
and its [converse for totally separated domains](pointwise-function-space-countable-totally-separated.md).
The second follows from the
[network construction](pointwise-function-space-countable-network.md)
and [evaluation into the second iterate](pointwise-function-space-network-zero-dimensional.md).
The third is the [separability test](boolean-pointwise-separable-domain.md)
applied to $Q$. $\blacksquare$
