---
name: Alexandroff duplicates reflect the P-space property
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.p-space, arg1.p-space]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.pSpace_reflect
lean_proof: "fun _ ↦ TopologyByExample.AlexandroffDuplicate.pSpace_reflect"
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is [a P-space](../properties/p-space.md), then $X$ is a P-space.

## Proof

The inner copy of $X$ has the subspace topology. Every countable family of relatively open sets is obtained by restricting a countable family of open sets of the ambient space. Their intersection is the restriction of an open set, hence relatively open. $\blacksquare$
