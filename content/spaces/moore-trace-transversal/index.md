---
name: Integer trace extensions of scattered Moore spaces without weak local compactness
family: moore-trace-extensions
hypothesis: [inhabited, hausdorff, regular, scattered, nonlocal, moore, real-size, weight, large-discrete]
requires: [ch]
order: 4
witness:
  X: TopologyByExample.MooreTraces.Transversal
  M: TopologyByExample.MooreTraces.transversalExtension required_pos_ch
witness_proofs:
  inhabited: 'TopologyByExample.MooreTraces.transversal_inhabited'
  hausdorff: 'TopologyByExample.MooreTraces.transversal_moore.out.1.2'
  regular: 'TopologyByExample.MooreTraces.transversal_moore.out.1.1'
  scattered: 'TopologyByExample.MooreTraces.transversal_scattered'
  nonlocal: 'TopologyByExample.MooreTraces.transversal_not_local'
  moore: 'TopologyByExample.MooreTraces.transversal_moore'
  real-size: 'TopologyByExample.MooreTraces.transversal_size'
  weight: 'TopologyByExample.TransversalFans.Data.allCountable_weight'
  large-discrete: 'TopologyByExample.MooreTraces.transversal_discrete'
example: 'the fan of all countable transversals over the real alphabet'
example_name: 'the integer extension of the real transversal fan'
construction: base
lean:
  module: TopologyByExample.Spaces.MooreTraceWitnesses
forms:
  subject: an integer trace extension of a scattered Moore space without weak local compactness
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Take an [integer trace extension](../../families/moore-trace-extensions/index.md)
of a scattered Moore space $X$ of size $\mathfrak c$ and weight
at most $\mathfrak c$ that is not weakly locally compact and
has a closed discrete subset of size $\mathfrak c$.

For example, take the
[fan of all countable transversals on the real alphabet](../transversal-fan-all-countable/index.md).
It is [scattered](../../families/transversal-fans/values/scattered.md)
and [Moore](../../families/transversal-fans/values/moore-space.md),
with [no compact neighbourhood at a tip](../../families/transversal-fans/values/not-weakly-locally-compact.md).
It has [size $\mathfrak c$](../../families/transversal-fans/values/cardinality-c.md)
and a [closed discrete set of that size](../../families/transversal-fans/values/closed-discrete-continuum.md).
Its [weight bound](../../families/transversal-fans/values/weight-at-most-c.md)
now allows the [simultaneous extension](../../theorems/moore-trace-simultaneous.md).

## Description

The extension is [separable](../../families/moore-trace-extensions/values/separable.md),
[Moore](../../families/moore-trace-extensions/values/moore-space.md)
and [scattered](../../families/moore-trace-extensions/values/scattered.md).
It is [not weakly locally compact](../../families/moore-trace-extensions/values/not-weakly-locally-compact.md),
[not normal](../../families/moore-trace-extensions/values/normal.md)
and [not countably paracompact](../../families/moore-trace-extensions/values/countably-paracompact.md).
