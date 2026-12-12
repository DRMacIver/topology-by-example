---
name: Alexandroff duplicates reflect hereditary paracompactness
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.hereditarily-paracompact, arg1.hereditarily-paracompact]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.paracompact_reflect
lean_proof: "fun _ ↦ TopologyByExample.AlexandroffDuplicate.paracompact_reflect"
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md), then $X$ is hereditarily paracompact.

## Proof

The inner copy of $X$ has the subspace topology. Each subspace of that copy is itself a subspace of the ambient space and so is paracompact. $\blacksquare$
