---
name: Partitions of a private extension
kind: transfer
operator: private-extension
clauses:
  - [~result.ultraconnected, arg1.ultraconnected]
  - [~result.biconnected, arg1.biconnected]
status: lean
lean: TopologyByExample.PrivateExtension.biconnected_of_extension
lean_proof: >-
  ⟨fun h ↦ by exact Classical.byContradiction fun hn ↦
  TopologyByExample.PrivateExtension.not_ultraconnected hn h,
  fun h ↦ by let := h; exact TopologyByExample.PrivateExtension.biconnected_of_extension⟩
---
## Statement

If the [private extension](../operators/private-extension.md) is
ultraconnected then $X$ is ultraconnected. If it is biconnected then
$X$ is biconnected.

## Proof

Disjoint nonempty closed sets in $X$ have disjoint nonempty closed
inverse images. Similarly a partition of $X$ into two nontrivial connected
sets lifts to such a partition of the extension, since
[expansion preserves connectedness](private-extension-connected.md).
Connectedness itself descends by projection. $\blacksquare$
