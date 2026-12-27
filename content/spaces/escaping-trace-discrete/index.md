---
name: Adapted extensions of scattered locally compact spaces
family: escaping-trace-extensions
hypothesis: [hausdorff, completely-regular, zero, scattered, local, countably-paracompact, noncompact, complete, adapted]
order: 1
witness:
  X: ℕ
  M: TopologyByExample.EscapingTraces.standard ℕ
witness_proofs:
  hausdorff: 'by infer_instance'
  completely-regular: 'by infer_instance'
  zero: 'by infer_instance'
  scattered: 'TopologyByExample.EscapingTraces.nat_scattered'
  local: 'by infer_instance'
  countably-paracompact: 'TopologyByExample.EscapingTraces.metric_covering'
  noncompact: 'TopologyByExample.EscapingTraces.nat_not_countably_compact'
  complete: 'TopologyByExample.EscapingTraces.complete_nat'
  adapted: 'TopologyByExample.EscapingTraces.standard_adapted ℕ'
example: 'the countably infinite discrete space'
example_name: 'an adapted extension of the discrete natural numbers'
construction: base
lean:
  module: TopologyByExample.Spaces.EscapingTraceWitnesses
forms:
  subject: an adapted extension of a scattered locally compact space
---
## Definition

Take an adapted [trace extension with escaping ultrafilters](../../families/escaping-trace-extensions/index.md)
of a scattered zero-dimensional locally compact Tychonoff space
$X$ admitting a [complete development](../../theorems/escaping-trace-ultrafilter.md).
Require $X$ to be countably paracompact but not countably compact.

For example, take the [discrete natural numbers](../discrete-naturals/index.md).
Singletons give a clopen base, compact neighbourhoods, a point-finite
and locally finite refinement of any cover, and at each level a
complete development. The singleton cover has no finite subcover.
An adapted extension exists by [second countability](../../theorems/escaping-trace-second.md).

## Description

The extension is [scattered](../../families/escaping-trace-extensions/values/scattered.md),
[locally compact](../../families/escaping-trace-extensions/values/locally-compact.md)
and [Moore](../../families/escaping-trace-extensions/values/moore-space.md).
It is [pseudocompact](../../families/escaping-trace-extensions/values/pseudocompact.md)
and [fails countable compactness](../../families/escaping-trace-extensions/values/countably-compact.md).
