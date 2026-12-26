---
name: 'Separating two closed sets'
order: 13
status: lean
lean: TopologyByExample.MooreGraphs.Data.separatedNhds_iff
---
## Statement

Disjoint closed sets $F,H$ in $X(A)$ have disjoint open
neighbourhoods if and only if the sets
$\{x:v_x\in F\}$ and $\{y:v_y\in H\}$ have disjoint stars
across them.

## Proof

*Sufficiency.* Take the union of the chosen stars on each
side, adding the edges of the corresponding closed set.
Both unions are open. Remove $H$ from the first union and
$F$ from the second. The resulting open neighbourhoods are
disjoint, since any remaining common point would have to
belong to stars on opposite sides.

*Necessity.* At each vertex of the two closed sets choose a
star contained in the open neighbourhood on its side. $\blacksquare$
