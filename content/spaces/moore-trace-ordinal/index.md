---
name: Integer trace extensions of compact scattered spaces of size $\aleph_1$ without first countability
family: moore-trace-extensions
hypothesis: [inhabited, hausdorff, regular, scattered, not-first, compact, local, patterns, first-size, weight]
order: 2
witness:
  X: OnePoint TopologyByExample.OmegaOne
  M: TopologyByExample.MooreTraces.ordinalExtension
witness_proofs:
  inhabited: 'by infer_instance'
  hausdorff: 'by infer_instance'
  regular: 'by infer_instance'
  scattered: 'TopologyByExample.MooreTraces.ordinal_scattered'
  not-first: 'TopologyByExample.OmegaOnePlusOne.not_firstCountableTopology'
  compact: 'by infer_instance'
  local: 'by infer_instance'
  patterns: 'TopologyByExample.MooreTraces.standard_patterns TopologyByExample.MooreTraces.ordinal_weight'
  first-size: 'TopologyByExample.MooreTraces.ordinal_size'
  weight: 'TopologyByExample.MooreTraces.weight_c_of_first TopologyByExample.MooreTraces.ordinal_weight'
example: 'traces on a base of the closed ordinal interval'
example_name: 'the integer extension with closed ordinal remainder'
construction: base
lean:
  module: TopologyByExample.Spaces.MooreTraceWitnesses
forms:
  subject: an integer trace extension with compact scattered remainder of size $\aleph_1$ lacking first countability
---
## Definition

Take an [integer trace extension](../../families/moore-trace-extensions/index.md)
of a compact Hausdorff scattered space $X$ of size $\aleph_1$
that is not first countable. Use traces representing every
finite membership pattern.

For example, take the [closed ordinal interval](../omega-one-plus-one/index.md)
$[0,\omega_1]$. Every nonempty subset has a least ordinal,
isolated in the subset. At the last point a countable family
of neighbourhoods cannot be a base since the supremum
of countably many countable ordinals is countable.
The order intervals and end rays give a base of size
at most $\aleph_1$, so take a
[simultaneous extension](../../theorems/moore-trace-simultaneous.md).

## Description

The extension is [compact](../../families/moore-trace-extensions/values/compact.md),
[Hausdorff](../../families/moore-trace-extensions/values/t2.md)
and [scattered](../../families/moore-trace-extensions/values/scattered.md).
Its [dense set of integers](../../families/moore-trace-extensions/values/separable.md)
is countable, while the extension itself has
[size $\aleph_1$](../../families/moore-trace-extensions/values/cardinality-aleph-one.md)
and [fails first countability](../../families/moore-trace-extensions/values/not-first-countable.md).
