---
name: Integer trace extensions of locally compact Moore spaces without a coarser metric
family: moore-trace-extensions
hypothesis: [inhabited, hausdorff, regular, local, moore, real-size, weight, large-discrete, non-submetrizable]
requires: [ch]
order: 5
witness:
  X: TopologyByExample.MooreTraces.Split
  M: TopologyByExample.MooreTraces.splitExtension required_pos_ch
witness_proofs:
  inhabited: 'TopologyByExample.MooreTraces.split_inhabited'
  hausdorff: 'TopologyByExample.MooreTraces.split_moore.out.1.2'
  regular: 'TopologyByExample.MooreTraces.split_moore.out.1.1'
  local: 'TopologyByExample.MooreTraces.split_local'
  moore: 'TopologyByExample.MooreTraces.split_moore'
  real-size: 'TopologyByExample.MooreTraces.split_size'
  weight: 'TopologyByExample.SplitSequences.Data.cantor_weight Cardinal.mk_real.le'
  large-discrete: 'TopologyByExample.MooreTraces.split_discrete'
  non-submetrizable: 'TopologyByExample.MooreTraces.split_not_submetrizable'
example: 'the split sequence fan with real rows and Cantor fibres'
example_name: 'the integer extension of the Cantor-fibre split sequence fan'
construction: base
lean:
  module: TopologyByExample.Spaces.MooreTraceWitnesses
forms:
  subject: an integer trace extension of a locally compact Moore space without a coarser metric
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Take an [integer trace extension](../../families/moore-trace-extensions/index.md)
of a locally compact Moore space $X$ of size $\mathfrak c$ and
weight at most $\mathfrak c$ that is not submetrizable and
has a closed discrete subset of size $\mathfrak c$.

For example, take the [split sequence fan with real rows and
Cantor fibres](../split-sequence-cantor/index.md).
It is [locally compact](../../families/split-sequence-fans/values/locally-compact.md)
and [Moore](../../families/split-sequence-fans/values/moore-space.md),
with [no coarser metric topology](../../families/split-sequence-fans/values/submetrizable.md).
It has [size $\mathfrak c$](../../families/split-sequence-fans/values/cardinality-c.md)
and a [closed discrete set of that size](../../families/split-sequence-fans/values/closed-discrete-continuum.md).
Its [weight bound](../../families/split-sequence-fans/values/weight-at-most-c.md)
now allows the [simultaneous extension](../../theorems/moore-trace-simultaneous.md).

## Description

The extension is [separable](../../families/moore-trace-extensions/values/separable.md),
[locally compact](../../families/moore-trace-extensions/values/locally-compact.md)
and [Moore](../../families/moore-trace-extensions/values/moore-space.md).
It [still has no coarser metric](../../families/moore-trace-extensions/values/submetrizable.md)
and [fails normality](../../families/moore-trace-extensions/values/normal.md)
and [countable paracompactness](../../families/moore-trace-extensions/values/countably-paracompact.md).
