---
name: No two infinite ordinals have disjoint neighbourhoods
status: lean
lean: TopologyByExample.CofiniteLeftRayOmegaOne.not_disjoint_nhds
order: 1
---
## Statement

Let $x$ and $y$ be infinite countable ordinals, that is, ordinals greater than every finite ordinal.
Then every neighbourhood of $x$ meets every neighbourhood of $y$.

## Proof

A neighbourhood $U$ of $x$ contains $[0, x] \setminus F$ for a finite set $F$, and a neighbourhood
$V$ of $y$ contains $[0, y] \setminus G$ for a finite set $G$. Both $[0, x]$ and $[0, y]$ contain
every finite ordinal, and only finitely many finite ordinals lie in $F \cup G$; any other finite
ordinal lies in $U \cap V$. $\blacksquare$
