---
name: 'Subsets disjoint from the original space are $G_\delta$'
order: 26
status: lean
lean: TopologyByExample.EscapingTraces.Data.outside_gdelta
---
## Statement

For every $S\subseteq Y$ the set $S\setminus X$ is a $G_\delta$ in $Y$.

## Proof

Take the union of $T(i,0)$ over $z_i\in S$ together with the
singletons of all integers in $S$. From this open set remove
the countably many integers outside $S$. Each such singleton
is closed since any other point admits a neighbourhood omitting
that integer. $\blacksquare$
