---
property: countably-metacompact
value: false
when: [t1, baire, hereditarily-lindelof, nonempty, separable, crowded]
status: lean
lean: TopologyByExample.CountableDeletion.not_countablyMetacompact
---
The space $X'$ is [Baire](baire.md) and
[countable sets are closed](countable-sets-closed.md). It has a countable
set $D$ such that [every open set containing cofinitely many points of $D$
is dense](../results/dense-neighbourhoods.md). The
[decreasing closed sets argument](../../../theorems/cofinite-neighbourhoods-countably-metacompact.md)
therefore rules out countable metacompactness. $\blacksquare$
