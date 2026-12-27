---
name: 'Compact ordinal patches with uncountable carrier and complement'
family: ordinal-patches
hypothesis: [large-carrier, misses, proper]
hypothesis_phrase: 'there is an uncountable closed carrier with uncountable complement'
order: 3
witness:
  P: TopologyByExample.OrdinalPatches.split
witness_proofs:
  large-carrier: 'TopologyByExample.OrdinalPatches.split_large'
  misses: 'TopologyByExample.OrdinalPatches.split_misses'
  proper: 'fun h ↦ TopologyByExample.OrdinalPatches.isolated_uncountable (TopologyByExample.OrdinalPatches.split_carrier.ordinary_iff.mp h).countable'
example: 'the ordinary nonisolated ordinals together with all isolated ordinals as a separate summand'
example_name: 'the space split at the limit ordinals'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalPatchCriteria
forms:
  subject: a compact ordinal patch space with uncountable carrier and complement
---
## Definition

Use [compact ordinal patches](../../families/ordinal-patches/index.md)
from an uncountable closed carrier with uncountable complement.
For example, take the nonisolated ordinals of $\omega_1$.
They form a closed set. They are unbounded since the supremum
of a strictly increasing sequence above any given ordinal is
a [countable ordinal](../omega-one/results/countable-sets-bounded.md)
and is nonisolated. Their complement contains every successor
ordinal and is also unbounded.

## Description

The [carrier](../../families/ordinal-patches/results/small-carrier.md)
precludes metacompactness and the $G_\delta$ property.
The [discrete complement](../../families/ordinal-patches/results/large-carrier.md)
precludes countable extent.
The space remains [completely normal](../../families/ordinal-patches/values/completely-normal.md)
and [countably paracompact](../../families/ordinal-patches/values/countably-paracompact.md).
