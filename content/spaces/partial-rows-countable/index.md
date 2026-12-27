---
name: 'Prefixes of a countable dense set of rows on $\omega_1$'
family: partial-row-spaces
hypothesis: [omega-one, countable, dense, few]
hypothesis_phrase: '$L=\omega_1$ and $D$ is countable and dense in $2^L$'
witness:
  L: TopologyByExample.OrdinalCombinatorics.OmegaOne
  D: TopologyByExample.InitialRows.shortRows
witness_proofs:
  omega-one: '⟨TopologyByExample.InitialRows.short_size, TopologyByExample.InitialRows.short_cof, TopologyByExample.InitialRows.short_below⟩'
  countable: TopologyByExample.InitialRows.short_countable
  dense: TopologyByExample.InitialRows.short_dense
  few: '(Cardinal.le_aleph0_iff_set_countable.mpr TopologyByExample.InitialRows.short_countable).trans_lt (Cardinal.aleph0_lt_aleph_one.trans_eq TopologyByExample.InitialRows.short_cof.symm)'
example: 'countably many rows dense in $2^{\omega_1}$'
example_name: 'the prefixes of countably many dense rows on $\omega_1$'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.InitialRowsProfiles
forms:
  subject: 'the space of prefixes of a countable dense set of rows on $\omega_1$'
---
## Definition

In the [space of partial rows](../../families/partial-row-spaces/index.md)
take $L=\omega_1$ and $D$ countable and dense in $2^{\omega_1}$.
Such rows can be [obtained](../../families/partial-row-spaces/results/countable-rows.md)
by assigning distinct binary sequences to the countable ordinals and
using all Boolean functions of finite initial segments of these sequences.

## Description

The space has
[cardinality](../../families/partial-row-spaces/values/cardinality-aleph-one.md)
and [density](../../families/partial-row-spaces/results/exact-density.md)
$\aleph_1$. It is [first countable](../../families/partial-row-spaces/values/first-countable.md)
and [hereditarily Lindelöf](../../families/partial-row-spaces/values/hereditarily-lindelof.md),
so it has [countable spread](../../theorems/hereditarily-lindelof-implies-countable-spread.md).
It is [meagre](../../families/partial-row-spaces/values/not-second-category.md)
and [fails core-compactness](../../families/partial-row-spaces/values/not-core-compact.md),
hence also [local compactness](../../theorems/locally-compact-implies-core-compact.md).

A binary sequence omitted by the full rows gives a
[continuous self-map without a fixed point](../../families/partial-row-spaces/values/not-fixed-point-property.md).

Every [path has countable image](../../families/partial-row-spaces/results/countable-images.md).
