---
name: A closed copy with countable dense complement
order: 2
status: lean
lean: TopologyByExample.OscillatingPairs.extension_structure
---
## Statement

There is a closed embedding of the
[oscillating pairs](../../oscillating-pairs/index.md) into $X$ whose
complement is a countable dense set of isolated points.

## Proof

Map $y$ to $(y,p)$. Projection on the first factor is the inverse
on this copy, and the copy is closed since $\{p\}$ is closed.
Each ordinary point in the second factor is isolated and has a
singleton fibre, so the complement $D$ consists of isolated points
and is countable.

Consider a basic neighbourhood of $(y,p)$ cut out by $V\times U$.
Choose $k$ with $d_k\in V$. Infinitely many columns have label $d_k$,
and $U$ contains a tail in all but finitely many columns. Thus the
neighbourhood meets $D$. $\blacksquare$
