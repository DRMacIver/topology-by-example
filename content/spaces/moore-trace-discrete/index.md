---
name: Integer trace extensions of a discrete space of size $\aleph_1$
family: moore-trace-extensions
hypothesis: [inhabited, hausdorff, regular, discrete-core, scattered, not-second, local, moore, first-size, weight, uncountable-discrete, clopen-base, nested, gdelta]
order: 3
witness:
  X: TopologyByExample.MooreTraces.Atoms
  M: TopologyByExample.MooreTraces.discreteExtension
witness_proofs:
  inhabited: 'TopologyByExample.MooreTraces.atoms_nonempty'
  hausdorff: 'by infer_instance'
  regular: 'by infer_instance'
  discrete-core: 'by infer_instance'
  scattered: 'TopologyByExample.MooreTraces.atoms_scattered'
  not-second: 'TopologyByExample.MooreTraces.atoms_not_second'
  local: 'by infer_instance'
  moore: 'TopologyByExample.MooreTraces.atoms_moore'
  first-size: 'TopologyByExample.MooreTraces.atoms_size'
  weight: 'TopologyByExample.MooreTraces.weight_c_of_first TopologyByExample.MooreTraces.atoms_weight'
  uncountable-discrete: 'TopologyByExample.MooreTraces.atoms_large_discrete'
  clopen-base: 'TopologyByExample.MooreTraces.Data.discrete_clopen TopologyByExample.MooreTraces.discreteExtension'
  nested: 'TopologyByExample.MooreTraces.Data.discrete_nested TopologyByExample.MooreTraces.discreteExtension'
  gdelta: 'TopologyByExample.MooreTraces.discrete_gdelta'
example: 'the first uncountable cardinal with the discrete topology and a simultaneous extension'
example_name: 'the integer extension of the discrete first uncountable cardinal'
construction: base
lean:
  module: TopologyByExample.Spaces.MooreTraceWitnesses
forms:
  subject: an integer trace extension of a discrete space of size $\aleph_1$
---
## Definition

Take an [integer trace extension](../../families/moore-trace-extensions/index.md)
of a discrete space $X$ of size $\aleph_1$.
Every base contains each singleton. Its trace is infinite,
and traces of different singletons meet in finite sets.
These singleton traces alone determine the extension by the
[smaller base lemma](../../families/moore-trace-extensions/results/smaller-base.md).

For example, use the discrete first uncountable cardinal
and choose a [simultaneous extension](../../theorems/moore-trace-simultaneous.md)
starting with its singleton base.

## Description

The space is [separable](../../families/moore-trace-extensions/values/separable.md),
[locally compact](../../families/moore-trace-extensions/values/locally-compact.md),
[zero-dimensional](../../families/moore-trace-extensions/values/zero-dimensional.md)
and [Moore](../../families/moore-trace-extensions/values/moore-space.md).
The discrete remainder is uncountable and closed, so the space
[lacks countable extent](../../families/moore-trace-extensions/values/countable-extent.md).
A base on $X$ must contain uncountably many singletons,
so [metrizability fails](../../families/moore-trace-extensions/values/metrizable.md).
Under the continuum hypothesis the same remainder
[rules out normality and countable paracompactness](../../families/moore-trace-extensions/results/discrete-obstruction.md).
