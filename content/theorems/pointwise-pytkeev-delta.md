---
name: The Pytkeev property of pointwise convergence on a δ-space
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.delta-space, ~arg2.metrizable, result.pytkeev]
lean_proof: "fun h _ ↦ TopologyByExample.PointwiseFunctionSpace.pytkeev_of_delta h"
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.pytkeev_of_delta
references:
  - {source: spm-bulletin-23, locator: '§3, p. 6', note: 'Sakai’s question about the real-valued function space'}
---
## Statement

If $X$ has the [$\delta$ property](delta-pytkeev-refinement.md) and
$Y$ is metrizable, the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [Pytkeev property](../properties/pytkeev.md).

## Proof

Take all open sets for $\mathcal Q$ in the
[cover criterion](pointwise-pytkeev-cover.md). Each open set
contains itself, and the required intersections of infinite
subfamilies exist by the [$\delta$ property](delta-pytkeev-refinement.md).
$\blacksquare$
