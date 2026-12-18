---
value: false
status: lean
lean: TopologyByExample.DenseSegmentFan.meagre
lean_proof: "fun h => h TopologyByExample.DenseSegmentFan.meagre"
---
Fix $j=(n,k)$. In every coordinate $i=(m,l)$ with $m>n$, all points of
$B_j$ have value zero. Every nonempty open set $U$ of $E$ contains an
$a_{(m,l)}$ with $m>n$. Indeed, choose $l$ with $f_l\in U$ by density
of the pairs $(f_l,g_l)$, then take $m$ sufficiently large using the
coordinatewise convergence $a_{(m,l)}\to f_l$. The point $a_{(m,l)}$ has
value one in coordinate $(m,l)$, so it is outside $B_j$.

Thus $B_j$ has empty interior in $X$. It is
[compact](sigma-compact.md) and hence closed, so it is nowhere dense.
The countably many branches cover $X$. $\blacksquare$
