---
name: 'Locally separable spaces whose one-point compactification is a W-space are strongly paracompact'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.locally-relatively-compact, ~result.w-space, ~arg1.locally-separable, arg1.strongly-paracompact]
status: lean
lean: TopologyByExample.WSpace.strong_of_local
lean_proof: >-
  @TopologyByExample.WSpace.strong_of_local X t
---
## Statement

Suppose $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
and [locally separable](../properties/locally-separable.md). If
its [one-point compactification](../operators/one-point-compactification.md)
is a [$W$-space](../properties/w-space.md), then $X$ is
[strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Use the [clopen supersets supplied by the strategy](one-point-w-space-clopen-hulls.md)
to [partition the space into clopen Lindelöf subspaces](clopen-finite-support-partition.md).
This makes $X$ [para-Lindelöf](clopen-lindelof-partition-implies-para-lindelof.md).
Together with local relative compactness that gives
[strong paracompactness](para-lindelof-locally-relatively-compact-implies-strongly-paracompact.md). $\blacksquare$
