---
name: 'Compact ordinal patches with countably infinite carrier'
family: ordinal-patches
hypothesis: [small-carrier, infinite-carrier, misses, proper]
hypothesis_phrase: 'there is a countably infinite closed carrier'
order: 1
witness:
  P: TopologyByExample.OrdinalPatches.head
witness_proofs:
  small-carrier: 'TopologyByExample.OrdinalPatches.head_small'
  infinite-carrier: 'TopologyByExample.OrdinalPatches.head_infinite'
  misses: 'TopologyByExample.OrdinalPatches.head_misses'
  proper: 'fun h ↦ TopologyByExample.OrdinalPatches.head_misses (TopologyByExample.OrdinalPatches.head.extent_iff.mp (TopologyByExample.countableExtent_of_limitPointCompact (by have := TopologyByExample.OrdinalPatches.head.countably_compact_iff.mpr h; exact TopologyByExample.limitPointCompact_of_countablyCompactSpace)))'
example: 'a countably infinite closed initial segment of $\omega_1$ with the rest discrete'
example_name: 'the space with discrete tail'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalPatchCriteria
forms:
  subject: a compact ordinal patch space with countably infinite carrier
---
## Definition

Use [compact ordinal patches](../../families/ordinal-patches/index.md)
from a countably infinite closed carrier $A$.
For example, take $A=[0,\tau]$ for a countably infinite ordinal
$\tau$. Such a $\tau$ exists since [countable subsets are bounded](../omega-one/results/countable-sets-bounded.md).
The complement is uncountable, so
[the topology is proper and the extent uncountable](../../families/ordinal-patches/results/large-carrier.md).

## Description

The space is a [sum](../../families/ordinal-patches/results/carrier.md)
of the countable carrier with an uncountable discrete space.
It is [metrizable](../../families/ordinal-patches/values/metrizable.md)
and [nondiscrete](../../families/ordinal-patches/values/not-discrete.md).
