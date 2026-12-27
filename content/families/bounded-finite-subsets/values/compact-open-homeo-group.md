---
property: compact-open-homeo-group
value: false
status: lean
lean: TopologyByExample.FiniteLevels.Point.not_compact_open
lean_proof: 'TopologyByExample.FiniteLevels.Point.not_compact_open h_positive h_several'
when: [positive, several]
---
Fix an $(n-1)$-element set $s$ and distinct one-element
extensions $y_j$ converging to $s$. Choose pairwise disjoint
$n$-element sets $e_j$ outside all these coordinates.
The $e_j$ are locally finite since every point has a nonempty
set of required coordinates. All the $y_j$ and $e_j$ are isolated.

For each $m$ shift one step to the right along
$$
  \cdots,e_{m+2},e_{m+1},e_m,y_m,y_{m+1},y_{m+2},\ldots
$$
and fix the other points. This is a homeomorphism. Only $s$
can be an accumulation point of the moving points, and both
shifts preserve convergence there. These maps converge to the
identity in the compact-open topology. Indeed a compact set $K$
misses the tail of the $e_j$, and if it meets arbitrarily late
$y_j$ then it contains $s$, so every open neighbourhood of $K$
contains the tail of the $y_j$. Yet the inverses send $y_m$ to
$e_m$. They never carry the compact convergent sequence with
its limit into the open complement of the $e_j$. $\blacksquare$
