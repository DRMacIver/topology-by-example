---
value: false
status: lean
lean: TopologyByExample.TwinCantor.countable_isMeagre_univ
lean_proof: "fun h => h TopologyByExample.TwinCantor.countable_isMeagre_univ"
---
The set $R$ is closed, and every nonempty open set meets $D_0\cup D_1$, so $R$ is nowhere dense.
Every nonempty open set contains $U\cap D_0$ or $U\cap D_1$ for some nonempty open $U\subseteq Q$,
and both sets are infinite. The space is Hausdorff, as its topology is finer than a Hausdorff one.
So each singleton is closed with empty interior. Thus the space is the union
of $R$ and of the countably many singletons in $D_0\cup D_1$, all nowhere dense. $\blacksquare$
