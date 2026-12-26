---
name: 'Connected open sets in the cone'
status: lean
lean: TopologyByExample.OrbitRepetition.tip_mem
order: 19
---
## Statement

For infinite $J$, every nonempty connected open subset of $F_J$
contains its apex.

## Proof

Suppose $U$ is open, contains a point $(t,tb)$ and misses the apex.
The directions $c$ such that $(t,tc)\in U$ form an open neighbourhood
of $b$ in the binary cube. Choose a basic neighbourhood inside it.
Since $J$ is infinite, the bit at some $j$ is unrestricted, so
both bit values occur. Away from the apex the bit at $j$ is the
$j$th weighted coordinate divided by the positive height. This
continuous function on $U$ takes both values in $\{0,1\}$, so $U$
is disconnected. $\blacksquare$
