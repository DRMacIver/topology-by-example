---
name: Adapted extensions of locally compact spaces with a nontrivial connected subspace
family: escaping-trace-extensions
hypothesis: [hausdorff, completely-regular, not-total, local, countably-paracompact, noncompact, complete, adapted, real-size]
order: 2
witness:
  X: ℝ
  M: TopologyByExample.EscapingTraces.standard ℝ
witness_proofs:
  hausdorff: 'by infer_instance'
  completely-regular: 'by infer_instance'
  not-total: 'TopologyByExample.EscapingTraces.real_not_total'
  local: 'by infer_instance'
  countably-paracompact: 'TopologyByExample.EscapingTraces.metric_covering'
  noncompact: 'TopologyByExample.EscapingTraces.real_not_countably_compact'
  complete: 'TopologyByExample.EscapingTraces.complete_real'
  adapted: 'TopologyByExample.EscapingTraces.standard_adapted ℝ'
  real-size: 'Cardinal.mk_real'
example: 'the real line'
example_name: 'an adapted extension of the real line'
construction: base
lean:
  module: TopologyByExample.Spaces.EscapingTraceWitnesses
forms:
  subject: an adapted extension of a locally compact space with a nontrivial connected subspace
---
## Definition

Take an adapted [trace extension with escaping ultrafilters](../../families/escaping-trace-extensions/index.md)
of a locally compact Tychonoff space $X$ of size $\mathfrak c$
that contains a nontrivial connected subspace. Require $X$ to be
countably paracompact but not countably compact, and to admit
a [complete development](../../theorems/escaping-trace-ultrafilter.md).

For example, use the [real line](../real-line/index.md).
Its usual complete metric gives a
[complete development](../../theorems/escaping-trace-metric.md)
and [paracompactness](../../theorems/metrizable-implies-paracompact.md).
The cover by $(-n,n)$ has no finite subcover.
An adapted extension exists by [second countability](../../theorems/escaping-trace-second.md).

## Description

The [separable](../../families/escaping-trace-extensions/values/separable.md)
[Moore space](../../families/escaping-trace-extensions/values/moore-space.md)
so obtained is [locally compact](../../families/escaping-trace-extensions/values/locally-compact.md)
and [not totally disconnected](../../families/escaping-trace-extensions/values/totally-disconnected.md).
It is [countably metacompact](../../families/escaping-trace-extensions/values/countably-metacompact.md)
but [not countably paracompact](../../families/escaping-trace-extensions/values/countably-paracompact.md).
