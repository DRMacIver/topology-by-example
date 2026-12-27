---
name: Integer trace extensions of connected compact metrizable spaces
family: moore-trace-extensions
hypothesis: [inhabited, hausdorff, regular, connected, second, compact, local, moore, patterns, real-size, weight]
order: 1
witness:
  X: unitInterval
  M: TopologyByExample.MooreTraces.intervalExtension
witness_proofs:
  inhabited: 'by infer_instance'
  hausdorff: 'by infer_instance'
  regular: 'by infer_instance'
  connected: 'by constructor <;> infer_instance'
  second: 'by infer_instance'
  compact: 'by infer_instance'
  local: 'by infer_instance'
  moore: 'TopologyByExample.MooreTraces.interval_moore'
  patterns: 'TopologyByExample.MooreTraces.standard_patterns TopologyByExample.MooreTraces.interval_weight'
  real-size: 'Cardinal.mk_unitInterval'
  weight: 'TopologyByExample.MooreTraces.weight_c_of_first TopologyByExample.MooreTraces.interval_weight'
example: 'traces representing finite patterns on a base of the unit interval'
example_name: 'the integer extension of the unit interval'
construction: base
lean:
  module: TopologyByExample.Spaces.MooreTraceWitnesses
forms:
  subject: an integer trace extension of a connected compact metrizable space
---
## Definition

Take an [integer trace extension](../../families/moore-trace-extensions/index.md)
of a nontrivial connected compact metrizable space $X$ of
cardinality $\mathfrak c$. Use traces representing every
finite membership pattern.

For example, take the [unit interval](../unit-interval/index.md)
and a [simultaneous extension](../../theorems/moore-trace-simultaneous.md)
of it. A countable base is given by intersections with open
intervals having rational endpoints.

## Description

The extension is [compact](../../families/moore-trace-extensions/values/compact.md)
and [second countable](../../families/moore-trace-extensions/values/second-countable.md).
[Regularity](../../families/moore-trace-extensions/values/regular.md)
and [Hausdorffness](../../families/moore-trace-extensions/values/t2.md)
therefore give [metrizability](../../theorems/regular-t2-second-countable-implies-metrizable.md).
The [isolated integers](../../families/moore-trace-extensions/results/isolated.md)
are [dense](../../families/moore-trace-extensions/values/separable.md),
yet the space is [not totally disconnected](../../families/moore-trace-extensions/values/totally-disconnected.md).
