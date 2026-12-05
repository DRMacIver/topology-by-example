---
value: false
status: lean
lean: TopologyByExample.CofiniteNatChain.not_compactSpace
---
## Proof

For each $n \in \mathbb{Z}$, the star $S_n = \{g_n\} \cup I_{n-1} \cup I_n$ is open in $X$: it contains $g_n$ and all of $I_{n-1}$ and $I_n$, and misses every other $I_m$. The family $\{S_n : n \in \mathbb{Z}\}$ covers $X$. Since each gluing point $g_n$ belongs only to $S_n$, no finite subfamily covers $X$, so $X$ is not compact. $\blacksquare$
