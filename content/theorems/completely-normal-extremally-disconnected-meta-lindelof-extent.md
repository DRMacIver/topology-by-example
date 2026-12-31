---
name: 'Hereditary Lindelöfness from meta-Lindelöf open subspaces'
kind: general
concerns:
  properties: [completely-normal, extremally-disconnected, countable-extent, meta-lindelof, t1, hereditarily-lindelof]
status: lean
lean: TopologyByExample.ExtremalExtent.hereditarilyLindelof_of_meta
---
## Statement

A [completely normal](../properties/completely-normal.md),
[extremally disconnected](../properties/extremally-disconnected.md)
[T₁](../properties/t1.md) space of
[countable extent](../properties/countable-extent.md) with every
open subspace [meta-Lindelöf](../properties/meta-lindelof.md)
is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

An uncountable discrete set would contain an
[uncountable closed discrete set](extremally-disconnected-discrete-subsets.md),
contrary to countable extent. Thus every subspace has
[countable spread](../properties/countable-spread.md). Each open subspace is
therefore [Lindelöf](countable-spread-meta-lindelof-implies-lindelof.md).
Given a cover of any subspace, lift its members to ambient open
sets and take a countable subcover of their union. $\blacksquare$
