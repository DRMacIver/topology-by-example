---
name: 'A set is $G_\delta$ if its inverse images under countably many closed maps covering the space are'
kind: general
concerns:
  properties: [gdelta-space]
status: lean
lean: TopologyByExample.CantorUltrafilter.gdelta_cover
---
## Statement

Let $f_i:Y_i\to X$ be countably many closed maps whose images cover
$X$. If $f_i^{-1}(S)$ is $G_\delta$ in $Y_i$ for every $i$, then
$S$ is $G_\delta$ in $X$. No continuity is needed.

## Proof

For each $i$ write $Y_i\setminus f_i^{-1}(S)$ as a countable union
of closed sets $F_{i,n}$. Each image $f_i(F_{i,n})$ is closed and
misses $S$. Conversely, any $x\notin S$ has a preimage in some $Y_i$,
which then lies in some $F_{i,n}$. Thus
$$
X\setminus S=\bigcup_{i,n} f_i(F_{i,n}),
$$
a countable union of closed sets. $\blacksquare$
