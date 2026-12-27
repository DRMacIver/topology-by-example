---
property: sigma-compact
value: false
when: [dense]
status: lean
lean: TopologyByExample.MarkedScottSum.not_sigma_compact
---
Let $K$ be compact in $P_A$. We show that the union
$F=\bigcup_{S\in K} S$ is nowhere dense in $C$.

*Closedness.* Suppose $b\notin F$. For each $S\in K$ some cylinder
$[b]_k$ misses $S$, since [supports are closed](../results/closed-graph.md).
Avoiding such a cylinder is an [open condition](../results/avoidance.md)
on the support. These opens increase with $k$ and cover $K$, so one
of them contains $K$. That cylinder misses $F$.

*Empty interior.* If $F$ contained a nonempty open set, density of
$A$ would give a mark $a$ in this open set. By
[uniform isolation](../results/uniform-isolation.md) a cylinder about
$a$ meets $F$ only at $a$. This is impossible in Cantor space, since
an arbitrarily late bit of $a$ can be changed.

A countable compact cover of $X_A$ restricts to a countable compact
cover of $P_A$. Since every singleton support occurs, the corresponding
sets $F$ would cover $C$. This contradicts the
[Baire property of compact metrizable spaces](../../../theorems/regular-weakly-locally-compact-implies-baire.md).
$\blacksquare$
