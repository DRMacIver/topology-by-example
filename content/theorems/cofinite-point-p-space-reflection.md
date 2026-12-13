---
name: Cofinite-point extensions reflect the P-space property
kind: transfer
operator: cofinite-point
clauses:
  - [~result.p-space, arg1.p-space]
status: lean
lean: TopologyByExample.CofinitePoint.pSpace_reflect
lean_proof: "fun _ ↦ TopologyByExample.CofinitePoint.pSpace_reflect"
---
## Statement

If the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is [a P-space](../properties/p-space.md), then $X$ is a P-space.

## Proof

The original copy of $X$ is an open subspace. Every countable family of relatively open sets is obtained by restricting a countable family of open sets of the ambient space. Their intersection is the restriction of an open set, hence relatively open. $\blacksquare$
