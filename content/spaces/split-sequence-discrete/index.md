---
name: Split sequence fans with $\mathfrak c$ rows and separate patches in a discrete fibre
family: split-sequence-fans
hypothesis: [real-rows, bounded, large-fibre, discrete-fibre, separate]
order: 1
witness:
  X: ℝ
  F: TopologyByExample.SplitSequences.Data.Tags ℝ
  M: TopologyByExample.SplitSequences.Data.discrete ℝ
witness_proofs:
  real-rows: 'Cardinal.mk_real'
  bounded: '⟨Cardinal.mk_real.le, TopologyByExample.SplitSequences.Data.tags_size Cardinal.mk_real.le⟩'
  large-fibre: 'TopologyByExample.SplitSequences.Data.tags_large'
  discrete-fibre: 'by infer_instance'
  separate: 'TopologyByExample.SplitSequences.Data.discrete_separate ℝ'
example: 'one point in the discrete fibre for each direction on the real rows'
example_name: 'the split sequence fan with discrete tags'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitSequenceExamples
forms:
  subject: a split sequence fan with discrete tags
references:
  - source: pearl-2003-topology-proceedings-problems
    locator: 'Rudin’s Lecture Notes, Problem E4, p. 112'
    note: 'The metacompactness and point-countable basis alternatives in van Douwen’s question on separable extensions.'
---
## Definition

Take a [split sequence fan](../../families/split-sequence-fans/index.md)
with $\mathfrak c$ rows, an uncountable discrete fibre of size at
most $\mathfrak c$, and separate patches.

For example, index the rows by the reals. Give the set of all
directions the discrete topology and use this set as the fibre.
Use the singleton $\{d\}$ as the patch of $d$ at every level.
The [binary choices of levels](../../families/split-sequence-fans/results/binary.md)
and the [count of directions](../../families/split-sequence-fans/results/counting.md)
give this fibre cardinality $\mathfrak c$.

## Description

This [scattered](../../families/split-sequence-fans/values/scattered.md)
[Moore space](../../families/split-sequence-fans/values/moore-space.md)
has [weight at most $\mathfrak c$](../../families/split-sequence-fans/values/weight-at-most-c.md).
It is [metacompact](../../families/split-sequence-fans/values/metacompact.md)
and has a [point-countable weakly uniform basis](../../families/split-sequence-fans/results/uniform.md).
It has [no coarser metrizable topology](../../families/split-sequence-fans/values/submetrizable.md).

If every $\lambda$-set in Cantor space has size at most $\aleph_1$
and $\mathfrak d>\aleph_1$, the [compact tests](../../families/split-sequence-fans/results/tests.md)
[preclude an embedding](../../theorems/transversal-fan-no-extension.md)
in any separable regular first countable space, in particular in
any separable [Moore space](../../properties/moore-space.md).
