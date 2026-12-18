---
name: Compactness of the shared extension of a nonempty space
kind: transfer
operator: shared-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.compact, result.compact]
  - [~result.compact, arg1.compact]
status: lean
lean: TopologyByExample.SharedExtension.compact
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.SharedExtension.compact,
  fun h ↦ by let := h; exact TopologyByExample.SharedExtension.compact_of_extension⟩
---
## Statement

For nonempty $X$, the [shared extension](../operators/shared-extension.md)
is compact if and only if $X$ is compact.

## Proof

For any nonempty compact $K\subseteq X$, an open cover of $E(K)$ has
a finite subfamily covering $K$. That same subfamily covers all the
corresponding leaves and all shared points. Taking $K=X$ gives the
forward construction. Conversely, $X$ is a closed subspace. $\blacksquare$
