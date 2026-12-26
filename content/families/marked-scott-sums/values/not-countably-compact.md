---
property: countably-compact
value: false
status: lean
lean: TopologyByExample.MarkedScottSum.not_countablyCompact
---
Let $(d_n)$ be dense in Cantor space. The supports omitting $d_n$
form an [open set](../results/avoidance.md) $U_n$, since every support
meets $\{d_n\}$ in a finite set. These sets cover $P_A$, for every support is
[closed](../results/closed-graph.md) and [countable](../results/leaves.md)
and so misses some $d_n$. Any finite set of branches lies in a single
support by repeated [unions](../results/common-lower.md), so no finite
subfamily covers. Adjoin $Q_A$ to obtain a cover of the sum. $\blacksquare$
