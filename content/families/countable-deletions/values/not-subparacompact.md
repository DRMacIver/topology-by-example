---
property: subparacompact
value: false
when: [t1, baire, hereditarily-lindelof, nonempty, separable, crowded]
status: lean
lean: TopologyByExample.CountableDeletion.not_subparacompact
---
The countable set $D$ with
[dense open neighbourhoods of all its cofinite subsets](../results/dense-neighbourhoods.md)
gives an open cover by complements of $D$ with one point restored.
Here [countable sets are closed](countable-sets-closed.md) and $X'$ is
[Baire](baire.md), so the
[double coverage argument](../../../theorems/cofinite-neighbourhoods-subparacompact.md)
precludes subparacompactness. $\blacksquare$
