---
name: Split sequence fans with countably infinitely many rows and compact developable fibres
family: split-sequence-fans
hypothesis: [infinite, countable, bounded, large-fibre, compact-fibre, separable-fibre, developable-fibre]
order: 3
witness:
  X: ℕ
  F: TopologyByExample.SplitSequences.Data.Bits
  M: TopologyByExample.SplitSequences.Data.compactNat
witness_proofs:
  infinite: 'by infer_instance'
  countable: 'by infer_instance'
  bounded: '⟨TopologyByExample.SplitSequences.Data.natural_bound, TopologyByExample.SplitSequences.Data.bits_size.le⟩'
  large-fibre: 'TopologyByExample.SplitSequences.Data.bits_large'
  compact-fibre: 'by infer_instance'
  separable-fibre: 'by infer_instance'
  developable-fibre: 'TopologyByExample.SplitSequences.Data.bits_developable'
example: 'binary cylinders in Cantor cells over the natural rows'
example_name: 'the countable-row split sequence fan with Cantor cells'
construction: base
lean:
  module: TopologyByExample.Spaces.SplitSequenceExamples
forms:
  subject: a countable-row split sequence fan with compact developable fibres
---
## Definition

Take a [split sequence fan](../../families/split-sequence-fans/index.md)
with countably infinitely many rows and an uncountable compact
separable developable fibre of size at most $\mathfrak c$.

For example, take $X=\mathbb N$ and the Cantor space as fibre.
As in the [real-row construction](../split-sequence-cantor/index.md)
give the directions distinct binary codes, using the first $n$
bits to specify the clopen patch at level $n$.

## Description

This [locally compact](../../families/split-sequence-fans/values/locally-compact.md)
[Moore space](../../families/split-sequence-fans/values/moore-space.md)
is [separable](../../families/split-sequence-fans/values/separable.md).
Its [closed discrete set of special points](../../families/split-sequence-fans/results/special.md)
has [at least continuum many points](../../families/split-sequence-fans/values/closed-discrete-continuum.md),
and the [whole space has that cardinality](../../families/split-sequence-fans/values/cardinality-c.md).
It is [neither meta-Lindelöf](../../families/split-sequence-fans/values/meta-lindelof.md)
[nor pseudonormal](../../families/split-sequence-fans/values/pseudonormal.md).
