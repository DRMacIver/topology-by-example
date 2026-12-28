---
value: false
status: lean
lean: TopologyByExample.MetricFanCap.not_compactOpen
---
Each homeomorphism of $F$ fixes the
[unique nonisolated point](../metric-fan/almost-discrete.md) $v$,
so it extends by fixing $q$. This identifies the homeomorphism
group of $F$ with a subgroup of the homeomorphism group of
$X=F\cup\{q\}$.

This identification is a topological embedding for the compact-open
topologies. Indeed consider a condition $h(K)\subseteq U$ with
$K$ compact and $U$ open in $X$. If $q\in K$, then the condition
requires $q\in U$ and hence $D\subseteq U$. Whether it holds is
independent of the chosen extension, since the two points outside
$D$ are fixed. If $q\notin K$, then $K$ is compact in $F$ and
the condition is just $h(K)\subseteq U\cap F$. Conversely, any
such condition from $F$ can be used in $X$ since $F$ is open.

The fan $F$ is [metrizable](../metric-fan/metrizable.md) and has
dense isolated points. It is neither discrete nor
[compact](../metric-fan/weakly-locally-compact.md). Thus its
[homeomorphism group is not topological for the compact-open topology](../../theorems/dense-isolated-metrizable-compact-open-homeo-group.md).
The same follows for $X$, since every subgroup of a topological
group is a topological group in the subspace topology. $\blacksquare$
