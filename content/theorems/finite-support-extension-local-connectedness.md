---
name: Local connectedness in the original subspace of a finite support extension
kind: transfer
operator: finite-support-extension
clauses:
  - [~result.locally-connected, arg1.locally-connected]
  - [~result.locally-path-connected, arg1.locally-path-connected]
status: lean
lean: TopologyByExample.FiniteSupportExtension.locallyConnected_of_extension
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.locallyConnected_of_extension,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.locallyPathConnected_of_extension⟩
---
## Statement

If the [finite support extension](../operators/finite-support-extension.md)
is locally connected, then $X$ is locally connected. If the extension
is locally path connected, then $X$ is locally path connected.

## Proof

Since [$X$ is open](finite-support-extension-open-embedding.md), every
open neighbourhood in $X$ is open in $F(X)$. A connected or path
connected open neighbourhood inside it in the extension is therefore
one in $X$ as well. $\blacksquare$
