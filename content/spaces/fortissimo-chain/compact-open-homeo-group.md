---
value: true
status: lean
lean: TopologyByExample.FortissimoChain.compactOpen
---
The points of $F$ are exactly the points with closed singleton. Indeed,
$F$ is closed and $T_1$, whereas the closure of each point of $T$ contains
$F$. Thus every homeomorphism preserves both sets.

Restriction embeds $\mathrm{Homeo}(X)$ as a subgroup of
$\mathrm{Homeo}(F) \times \mathrm{Homeo}(T)$ with the compact-open
topologies. To see continuity, take a compact set $K$ in either subspace
and a relatively open set $U$ there. Since $K$ is compact in $X$ and
$U$ is the trace of an open set $V$ of $X$, the condition that the
restriction send $K$ into $U$ is just $h(K) \subseteq V$.
Conversely, if $K$ is compact in $X$, then $K \cap F$ is compact because
$F$ is closed, and $K \cap T$ is compact because $T$ is
[Noetherian](../nat-top-scott/noetherian.md). Thus $h(K) \subseteq V$
is a pair of compact-open conditions on the restrictions.

Every nonempty subspace of $F$ either has an isolated ordinal or is the
singleton $\{p\}$. Thus $F$ is scattered, and it is
[anticompact](../../families/fortissimo-spaces/values/anticompact.md).
The homeomorphism groups of [scattered anticompact spaces](../../theorems/scattered-anticompact-implies-compact-open-homeo-group.md)
and [Noetherian spaces](../../theorems/noetherian-implies-compact-open-homeo-group.md)
are topological groups. The same follows for the subgroup. $\blacksquare$
