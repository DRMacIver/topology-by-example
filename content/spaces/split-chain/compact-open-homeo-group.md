---
value: true
status: lean
lean: TopologyByExample.UpperChain.compactOpen
---
The closed singletons are precisely those in $K$.
Indeed $K$ is closed and [Hausdorff](../split-compactum/t2.md),
whereas the closure of every point of $T$ contains all of $K$.
Thus homeomorphisms preserve both pieces.

Restriction identifies the homeomorphism group of $X$ with a subgroup
of $\mathrm{Homeo}(K)\times\mathrm{Homeo}(T)$. This is a topological
embedding for the compact-open topologies. In one direction, a compact
set in either piece is compact in $X$, and a relatively open set is
the trace of an open set of $X$. A compact-open condition on either
restriction therefore gives a compact-open condition on the original map.
Conversely, a compact set in $X$ has compact traces on $K$ and $T$
because $K$ is closed and $T$ is [Noetherian](../nat-top-scott/noetherian.md).
Thus each compact-open condition on the original map is a pair of
compact-open conditions on the restrictions.

The homeomorphism groups of [compact Hausdorff spaces](../../theorems/compact-t2-implies-compact-open-homeo-group.md)
and of [Noetherian spaces](../../theorems/noetherian-implies-compact-open-homeo-group.md)
are topological groups. Since $K$ is [compact](../split-compactum/compact.md),
both factors are topological groups, and so is the subgroup. $\blacksquare$
