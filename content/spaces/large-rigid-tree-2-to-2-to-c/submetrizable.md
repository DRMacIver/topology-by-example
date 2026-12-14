---
value: true
status: lean
lean: instance
---
## Proof

For each $n$, let $t_n(x)$ be the list obtained from $x$ by deleting most recent letters as long as the most recent letter has third coordinate at least $n$; so $t_n(x)$ is the empty list or a final segment of $x$ whose most recent letter has third coordinate less than $n$. For every list $x$, $u_x$-almost every letter $d$ has third coordinate at least $n$, and then $t_n(d :: x) = t_n(x)$; so $t_n$ is locally constant, hence continuous into the discrete space of lists. If $n$ exceeds every third coordinate of the letters of $x$, then $t_n(x) = x$, so the map $x \mapsto (t_n(x))_n$ into the countable power of the discrete space of lists is injective. That power is metrizable, so the topology induced by the map is a coarser metrizable topology. $\blacksquare$
