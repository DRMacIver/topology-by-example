---
name: '$k_2$-Hausdorffness, coherence and well-filteredness at infinity over locally relatively compact spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.locally-relatively-compact, ~arg1.k2-hausdorff, result.k2-hausdorff]
  - [~arg1.locally-relatively-compact, ~arg1.coherent, result.coherent]
  - [~arg1.locally-relatively-compact, ~arg1.well-filtered, result.well-filtered]
status: lean
lean: TopologyByExample.OnePointTests.transfers
lean_proof: >-
  ⟨fun h ↦ (@TopologyByExample.OnePointTests.relative X t h).two,
  fun h ↦ (@TopologyByExample.OnePointTests.relative X t h).coherent,
  fun h ↦ (@TopologyByExample.OnePointTests.relative X t h).filtered⟩
---
## Statement

If $X$ is [locally relatively compact](../properties/locally-relatively-compact.md),
then each of
[$k_2$-Hausdorffness](../properties/k2-hausdorff.md),
[coherence](../properties/coherent.md) and
[well-filteredness](../properties/well-filtered.md) passes to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

It suffices that [compact sets have compact closures](one-point-compact-closure-transfers.md).
A compact set $K$ is covered by finitely many open
sets with compact closures. Their closures have compact union containing
$\overline K$ as a closed subset. $\blacksquare$
