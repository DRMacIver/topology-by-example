---
name: Adapted extensions with both a large closed discrete set and a nontrivial connected subspace
family: escaping-trace-extensions
hypothesis: [hausdorff, completely-regular, not-total, local, countably-paracompact, noncompact, complete, adapted, real-size, large-discrete]
requires: [ch]
order: 5
witness:
  X: TopologyByExample.EscapingTraces.Lines
  M: TopologyByExample.EscapingTraces.lines required_pos_ch
witness_proofs:
  hausdorff: 'by infer_instance'
  completely-regular: 'by infer_instance'
  not-total: 'TopologyByExample.EscapingTraces.lines_not_totally_disconnected'
  local: 'TopologyByExample.EscapingTraces.lines_locally_compact'
  countably-paracompact: 'TopologyByExample.EscapingTraces.metric_covering'
  noncompact: 'TopologyByExample.EscapingTraces.lines_not_countably_compact'
  complete: 'TopologyByExample.EscapingTraces.lines_complete'
  adapted: 'TopologyByExample.EscapingTraces.lines_adapted required_pos_ch'
  real-size: 'TopologyByExample.EscapingTraces.lines_size'
  large-discrete: 'TopologyByExample.EscapingTraces.lines_discrete'
example: 'the disjoint sum of continuum many lines'
example_name: 'an adapted extension of the disjoint sum of continuum many lines'
construction: base
lean:
  module: TopologyByExample.Spaces.EscapingTraceWitnesses
forms:
  subject: an adapted extension with a large closed discrete set and a nontrivial connected subspace
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Take an adapted [trace extension with escaping ultrafilters](../../families/escaping-trace-extensions/index.md)
of a locally compact Tychonoff space $X$ of cardinality $\mathfrak c$
admitting a [complete development](../../theorems/escaping-trace-ultrafilter.md).
Require $X$ to contain both a connected subspace with at least two points
and a closed discrete set of size $\mathfrak c$, and to be countably
paracompact but not countably compact.

For example, take $D\times\mathbb R$ where $D$ is the
[discrete real line](../discrete-reals/index.md).
The clopen copies of the [ordinary line](../real-line/index.md)
supply connected subspaces and compact neighbourhoods.
The set $D\times\{0\}$ is closed discrete of size $\mathfrak c$.
Each line is closed and fails countable compactness.
The product of the discrete metric and the usual complete metric
gives [paracompactness](../../theorems/metrizable-implies-paracompact.md)
and a [complete development](../../theorems/escaping-trace-metric.md).
Both the underlying set and the union of countable bases on the
lines have size $\mathfrak c$, so the
[construction under CH](../../theorems/escaping-trace-ch.md) applies.

## Description

The resulting [Moore space](../../families/escaping-trace-extensions/values/moore-space.md)
is [separable](../../families/escaping-trace-extensions/values/separable.md)
and [pseudocompact](../../families/escaping-trace-extensions/values/pseudocompact.md).
It still has a [closed discrete subspace of size $\mathfrak c$](../../families/escaping-trace-extensions/values/closed-discrete-continuum.md)
and is [not totally disconnected](../../families/escaping-trace-extensions/values/totally-disconnected.md).
