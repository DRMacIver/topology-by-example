---
name: Hereditary paracompactness and open extensions
kind: transfer
operator: open-extension
clauses:
  - [~result.hereditarily-paracompact, arg1.hereditarily-paracompact]
lean_proof: "fun _ ↦ TopologyByExample.OpenExtension.paracompact_reflect"
status: lean
lean: TopologyByExample.OpenExtension.paracompact_reflect
---
## Statement

If the [open extension](../operators/open-extension.md) $X^{\triangledown}$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md), then $X$ is hereditarily paracompact.

## Proof

Passage to a subspace preserves the property, since a subspace of a subspace is a subspace of the original space. $\blacksquare$
