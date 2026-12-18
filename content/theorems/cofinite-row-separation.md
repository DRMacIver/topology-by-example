---
name: Countability and separation in a cofinite row extension
kind: transfer
operator: cofinite-row
clauses:
  - [~arg1.countable, result.countable]
  - [~arg1.t1, result.t1]
  - [~arg1.totally-disconnected, result.totally-disconnected]
  - [~result.scattered, arg1.scattered]
status: lean
lean: TopologyByExample.CofiniteRow.totallyDisconnected
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.CofiniteRow.countable,
  fun h ↦ by let := h; exact TopologyByExample.CofiniteRow.t1,
  fun h ↦ by let := h; exact TopologyByExample.CofiniteRow.totallyDisconnected,
  fun h ↦ by let := h; exact TopologyByExample.CofiniteRow.scattered_of_extension⟩
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) preserves
countability, the $T_1$ property and total disconnectedness.
If the extension is scattered, so is $X$.

## Proof

Adjoining a countable set to a countable space leaves it countable.
Each added singleton is clopen, since its complement contains the
whole original space and all but one added point. A singleton closed
in $X$ remains closed in the extension because $X$ is closed there.
This proves the $T_1$ assertion.

A connected set containing $d_n$ must lie in the clopen singleton
$\{d_n\}$. Any connected set missing
all the added points lies in $X$, so total disconnectedness is preserved.
Scatteredness passes to the subspace $X$. $\blacksquare$
