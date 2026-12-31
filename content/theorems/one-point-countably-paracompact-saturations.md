---
name: 'Coherence and well-filteredness at infinity under nodec or a $G_\delta$ diagonal'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countably-paracompact, ~arg1.nodec, ~arg1.coherent, result.coherent]
  - [~arg1.countably-paracompact, ~arg1.nodec, ~arg1.well-filtered, result.well-filtered]
  - [~arg1.countably-paracompact, ~arg1.gdelta-diagonal, ~arg1.coherent, result.coherent]
  - [~arg1.countably-paracompact, ~arg1.gdelta-diagonal, ~arg1.well-filtered, result.well-filtered]
status: lean
lean: TopologyByExample.OnePointTests.countable
lean_proof: >-
  ⟨fun h n ↦ (@TopologyByExample.OnePointTests.nodec X t h n).coherent,
  fun h n ↦ (@TopologyByExample.OnePointTests.nodec X t h n).filtered,
  fun h d ↦ (@TopologyByExample.OnePointTests.diagonal_test X t h d).coherent,
  fun h d ↦ (@TopologyByExample.OnePointTests.diagonal_test X t h d).filtered⟩
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md).
If $X$ is [nodec](../properties/nodec.md) or has a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md), then
[coherence](../properties/coherent.md) and
[well-filteredness](../properties/well-filtered.md) each pass to its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

The closure of each compact set is
[countably compact](countably-paracompact-compact-closure-countably-compact.md)
and inherits the extra property. It is therefore compact by the
[nodec condition](nodec-countably-compact-imply-compact.md) or by the
[$G_\delta$ diagonal condition](countably-compact-gdelta-diagonal-implies-compact.md).
Apply the [compact closure transfers](one-point-compact-closure-transfers.md).
$\blacksquare$
