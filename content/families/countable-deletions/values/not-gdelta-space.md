---
property: gdelta-space
value: false
when: [t1, baire, hereditarily-lindelof, nonempty, separable, crowded]
status: lean
lean: TopologyByExample.CountableDeletion.not_gdeltaSpace
---
Take a countable subset $D$ with
[every open neighbourhood dense](../results/dense-neighbourhoods.md).
It is [closed in $X'$](countable-sets-closed.md) and proper, since the
nonempty Baire space $X$ has no isolated points and each singleton is
closed. If $D$ were a $G_\delta$ in $X'$, the
[Baire property](baire.md) would make it dense, a contradiction. $\blacksquare$
