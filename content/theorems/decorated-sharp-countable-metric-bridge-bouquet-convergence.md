---
name: Convergence properties of decorated sharp countable metric bridge bouquets
kind: transfer
operator: decorated-sharp-countable-metric-bridge-bouquet
clauses:
  - [~arg1.first-countable, result.first-countable]
  - [~result.first-countable, arg1.first-countable]
status: lean
lean: TopologyByExample.MetricBridge.sharpExtra_first
lean_proof: "⟨(TopologyByExample.MetricBridge.sharpExtra_first X).mp, (TopologyByExample.MetricBridge.sharpExtra_first X).mpr⟩"
---
## Statement

The [decorated sharp countable metric bridge bouquet](../operators/decorated-sharp-countable-metric-bridge-bouquet.md) is first countable if and only if $X$ is first countable.

## Proof

Each non-apex point lies in an open copy of the first-countable model, each shared apex has a
countable neighbourhood basis of uniform tubes lifted from a countable basis in the model, and each
spine point $x\in X$ has a countable basis of product collars whenever $x$ has a countable
neighbourhood basis in $X$. Conversely, $X$ embeds into the bouquet as its spine, so first
countability of the bouquet implies first countability of $X$. $\blacksquare$
