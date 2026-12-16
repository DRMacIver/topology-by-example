---
value: false
status: lean
lean: TopologyByExample.IncidenceChain.not_pseudonormal
---
The vertices at height zero form a closed discrete set. Indeed,
basic neighbourhoods at vertices omit all other vertices, and both
ends have neighbourhoods missing this height.

Partition the row into the countable set of vertices $(0,n)$ for
$n\in\mathbb N$ and all remaining vertices. Both parts are closed.
By the [neighbourhood intersection result](results/meeting-neighbourhoods.md)
applied with $W_n=U$ for all $n$, any open set $U$ containing the
first part has closure containing all but countably many vertices
of the second part. Disjoint open neighbourhoods are impossible. $\blacksquare$
