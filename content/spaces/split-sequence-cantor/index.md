---
name: Split sequence fans with $\mathfrak c$ rows and compact developable fibres
family: split-sequence-fans
hypothesis: [real-rows, bounded, large-fibre, compact-fibre, separable-fibre, developable-fibre]
order: 2
witness:
  X: ℝ
  F: TopologyByExample.SplitSequences.Data.Bits
  M: TopologyByExample.SplitSequences.Data.compactReal
witness_proofs:
  real-rows: 'Cardinal.mk_real'
  bounded: '⟨Cardinal.mk_real.le, TopologyByExample.SplitSequences.Data.bits_size.le⟩'
  large-fibre: 'TopologyByExample.SplitSequences.Data.bits_large'
  compact-fibre: 'by infer_instance'
  separable-fibre: 'by infer_instance'
  developable-fibre: 'TopologyByExample.SplitSequences.Data.bits_developable'
example: 'binary cylinders in Cantor cells over the real rows'
example_name: 'the split sequence fan with Cantor cells'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitSequenceExamples
forms:
  subject: a split sequence fan with compact developable fibres
references:
  - source: pearl-2003-topology-proceedings-problems
    locator: 'Rudin’s Lecture Notes, Problem E4, p. 112'
    note: 'The locally compact alternative in van Douwen’s question on separable extensions.'
---
## Definition

Take a [split sequence fan](../../families/split-sequence-fans/index.md)
with $\mathfrak c$ rows and an uncountable compact separable
developable fibre of size at most $\mathfrak c$.

For example, take the real rows and the Cantor space
$\{0,1\}^{\mathbb N}$ as fibre. There are
[at most $\mathfrak c$ directions](../../families/split-sequence-fans/results/counting.md).
Give each direction $d$ a distinct binary sequence $b_d$.
Let $P(d,n)$ consist of the sequences agreeing with $b_d$ on the
first $n$ coordinates. These sets are nonempty and clopen.
Two different codes yield disjoint patches once their first
difference has been included.

## Description

This [locally compact](../../families/split-sequence-fans/values/locally-compact.md)
[Moore space](../../families/split-sequence-fans/values/moore-space.md)
has [weight at most $\mathfrak c$](../../families/split-sequence-fans/values/weight-at-most-c.md).
It [fails meta-Lindelöfness](../../families/split-sequence-fans/values/meta-lindelof.md)
and [is not pseudonormal](../../families/split-sequence-fans/values/pseudonormal.md).

If every $\lambda$-set in Cantor space has size at most $\aleph_1$
and $\mathfrak d>\aleph_1$, the
[compact tests](../../families/split-sequence-fans/results/tests.md)
[rule out an embedding](../../theorems/transversal-fan-no-extension.md)
in a separable regular first countable space, hence in a separable
[Moore space](../../properties/moore-space.md).
