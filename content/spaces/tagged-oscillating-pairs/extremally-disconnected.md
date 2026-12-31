---
value: false
status: lean
lean: TopologyByExample.SplitRows.old_not_extremallyDisconnected
---
If $T$ were extremally disconnected, disjoint open sets of $T$
would have disjoint closures. For an open $U\subseteq Y$ apply this
to the preimages of $U$ and $Y\setminus\overline U$.
Since [taking closures of open sets commutes with pullback](results/closure.md)
and $p$ is onto, $\overline U$ misses the closure of its complement.
Thus $\overline U$ is open. This contradicts
[the failure of extremal disconnectedness in $Y$](../oscillating-pairs/extremally-disconnected.md). $\blacksquare$
