---
name: Cofinite-point extensions reflect hereditary paracompactness
kind: transfer
operator: cofinite-point
clauses:
  - [~result.hereditarily-paracompact, arg1.hereditarily-paracompact]
status: lean
lean: TopologyByExample.CofinitePoint.paracompact_reflect
lean_proof: "fun _ ↦ TopologyByExample.CofinitePoint.paracompact_reflect"
---
## Statement

If the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md), then $X$ is hereditarily paracompact.

## Proof

The original copy of $X$ is an open subspace. Each subspace of that copy is itself a subspace of the ambient space and so is paracompact. $\blacksquare$
