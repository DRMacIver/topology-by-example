---
name: 'Prefixes of all binary rows on $\omega_1$'
family: partial-row-spaces
hypothesis: [omega-one, full]
hypothesis_phrase: '$L=\omega_1$ and $D=2^{\omega_1}$'
witness:
  L: TopologyByExample.OrdinalCombinatorics.OmegaOne
  D: '(Set.univ : Set (TopologyByExample.OrdinalCombinatorics.OmegaOne → Bool))'
witness_proofs:
  omega-one: '⟨TopologyByExample.InitialRows.short_size, TopologyByExample.InitialRows.short_cof, TopologyByExample.InitialRows.short_below⟩'
  full: rfl
example: 'all binary rows on $\omega_1$'
example_name: 'the space of all countable binary prefixes'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.InitialRowsProfiles
forms:
  subject: 'the space of prefixes of all binary rows on $\omega_1$'
---
## Definition

In the [space of partial rows](../../families/partial-row-spaces/index.md)
take $L=\omega_1$ and $D=2^{\omega_1}$. The points are all binary
sequences of countable ordinal length. A basic neighbourhood of a
sequence specifies its bits at finitely many positions, requiring
each of these positions to be defined.

## Description

The space has [a basis of compact open sets](../../families/partial-row-spaces/values/compact-open-basis.md),
so it is [locally compact](../../theorems/compact-open-basis-implies-locally-compact.md).
It satisfies the [countable chain condition](../../families/partial-row-spaces/values/countable-chain-condition.md)
and contains an [uncountable discrete subset](../../families/partial-row-spaces/values/not-countable-spread.md).

Countable sets of positions are bounded in $\omega_1$. This gives a
[winning strategy in the strong Choquet game](../../families/partial-row-spaces/values/strongly-choquet.md)
and the [fixed-point property](../../families/partial-row-spaces/values/fixed-point-property.md).

The space admits [injective paths between distinct points](../../families/partial-row-spaces/values/injectively-path-connected.md),
although it is [not locally connected](../../families/partial-row-spaces/values/not-locally-connected.md).
