---
name: Paths in the two coordinates
order: 8
status: lean
lean: TopologyByExample.CofiniteCross.joined_iff
---
## Statement

A path joins $(a,b)$ to $(a',b')$ in the grid if and only if paths
in the factors join $a$ to $a'$ and $b$ to $b'$.

## Proof

*Paths in the factors give a path in the grid.*
Follow the first path on row $b$ and then the second on
column $a'$. The parametrisations of the lines are continuous, so
the concatenation is a path in the grid.

*A path in the grid gives paths in the factors.*
Compose the path with the two continuous coordinate projections.
$\blacksquare$
