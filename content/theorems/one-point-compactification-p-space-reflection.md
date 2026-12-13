---
name: One-point compactifications reflect the P-space property
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.p-space, arg1.p-space]
status: lean
lean: TopologyByExample.OnePointTransfers.pSpace_reflect
lean_proof: "fun _ ↦ TopologyByExample.OnePointTransfers.pSpace_reflect"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$ is [a P-space](../properties/p-space.md), then $X$ is a P-space.

## Proof

The original copy of $X$ is an open subspace. Every countable family of relatively open sets is obtained by restricting a countable family of open sets of the ambient space. Their intersection is the restriction of an open set, hence relatively open. $\blacksquare$
