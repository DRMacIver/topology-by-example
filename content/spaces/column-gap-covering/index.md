---
name: Pseudocompact two-sided gap space with column limits
family: column-gaps
requires: [bounding-number-aleph-one]
hypothesis: [covers]
order: 4
witness:
  C: '(TopologyByExample.ColumnGap.exists_covers_iff.mpr required_pos_bounding_2d_number_2d_aleph_2d_one).choose'
witness_proofs:
  covers: '(TopologyByExample.ColumnGap.exists_covers_iff.mpr required_pos_bounding_2d_number_2d_aleph_2d_one).choose_spec'
example: 'an array supplied by the existence theorem using the scale partition with empty initial layers'
example_name: the pseudocompact space obtained by adjoining column limits
construction: base
lean:
  module: TopologyByExample.Spaces.ColumnGapExamples
forms:
  subject: a pseudocompact two-sided gap space with column limits
---
## Definition

Assume [the bounding number is $\aleph_1$](../../axioms/bounding-number-aleph-one.md).
Take a [two-sided gap space with column limits](../../families/column-gaps/index.md)
in which every infinite subset of the array meets a column or a layer
increment in infinitely many points. For example, take the
[scale partition with empty initial layers](../../families/column-gaps/results/scale.md).

## Description

The space is [pseudocompact](../../families/column-gaps/values/pseudocompact.md)
and has [countable extent](../../families/column-gaps/values/countable-extent.md).
The column limits witness
[failure of countable compactness](../../families/column-gaps/values/not-countably-compact.md).
The space is also
[first countable](../../families/column-gaps/values/first-countable.md),
[separable](../../families/column-gaps/values/separable.md),
[zero-dimensional](../../families/column-gaps/values/zero-dimensional.md)
and [$T_1$](../../families/column-gaps/values/t1.md), hence Tychonoff by
[complete regularity](../../theorems/zero-dimensional-implies-completely-regular.md).
Its [compact neighbourhoods](../../families/column-gaps/values/weakly-locally-compact.md)
give [local compactness](../../theorems/regular-weakly-locally-compact-implies-locally-compact.md)
by [regularity](../../theorems/completely-regular-implies-regular.md).
