---
value: true
status: lean
lean: TopologyByExample.ColumnBranches.pseudonormal
---
As in the [branching fence over a Ψ-space](../luzin-branches/pseudonormal.md),
a countable closed set lies in $X\times\{t\}$. Indeed a vertex in
it would force all its children into the set, an edge would force
vertices, and $a$ would force initial edges.

Write such a closed set as $F\times\{t\}$. Its preimage $F$ under the
embedding $x\mapsto(x,t)$ is countable and closed in $X$.
For any closed $D$ disjoint
from it, use [separation in a product slice](../../theorems/pseudonormal-zero-dimensional-product-slice.md)
with $U=(X\times T_1)\setminus D$. The hypotheses hold since $X$ is
[pseudonormal](../luzin-columns/pseudonormal.md) and
[zero-dimensional](../luzin-columns/zero-dimensional.md), and
$\overline{T_{m+1}}\subseteq T_m$ in $V$. We obtain disjoint open
sets in the product containing $F\times\{t\}$ and the complement of $U$.
The first misses $X\times\{e_0\}$, so adjoining $a$ just to the
second gives the required separation. $\blacksquare$
