---
value: true
status: lean
lean: TopologyByExample.Spaces.OrderedTree.pSpace
---
Let $V_0, V_1, \dots$ be neighbourhoods of a point $x$. The space has no endpoints, so each $V_n$ contains an open interval $(l_n, r_n)$ around $x$. The countable set $\{l_n, r_n : n \in \mathbb N\}$ is closed and does not contain $x$, so some open interval $(l, r)$ around $x$ misses it. Then $l_n \le l$ and $r \le r_n$ for every $n$, so $(l, r) \subseteq \bigcap_n V_n$. $\blacksquare$
