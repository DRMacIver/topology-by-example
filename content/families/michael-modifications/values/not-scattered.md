---
property: scattered
value: false
when: [nonempty, t1, perfect, dense-retained]
status: lean
lean: TopologyByExample.MichaelModification.not_scattered
---
The [retained subspace](../results/retained.md) $D$ is nonempty
by density. If $x\in D$ and $U$ is an open neighbourhood of $x$ in $X$,
then $U\setminus\{x\}$ is open by $T_1$ separation and nonempty since
$X$ has no isolated points. It meets $D$, so $D$ has no isolated points. $\blacksquare$
