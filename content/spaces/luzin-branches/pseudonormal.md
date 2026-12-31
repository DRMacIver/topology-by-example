---
value: true
status: lean
lean: TopologyByExample.LuzinBranches.pseudonormal
---
Let $C,D$ be disjoint closed sets with $C$ countable. If $C$ contains
$(x,v_{n,w})$, it contains $(x,v_{n,rw})$ for every real $r$, since
every neighbourhood of that point contains $(x,v_{n,w})$. If $C$
contains $(x,e_n)$ it contains $(x,v_{n,w})$ for every $w$. Neither is
possible. Nor can $C$ contain $a$, since it would contain
$X\times\{e_0\}$. Thus $C=F\times\{t\}$ for a countable closed
subset $F$ of $X$.

As $\overline{T_{m+1}}\subseteq T_m$, the point $t$ satisfies the
shrinking condition for [separation in a product slice](../../theorems/pseudonormal-zero-dimensional-product-slice.md).
Indeed each vertex or edge outside $T_m$ has a neighbourhood missing
$T_{m+1}$. Since $X$ is [pseudonormal](../luzin-traces/pseudonormal.md)
and [zero-dimensional](../luzin-traces/zero-dimensional.md), apply
that result with $U=(X\times T_1)\setminus D$. Obtain disjoint open
sets $G,H$ in the product containing $C$ and the complement of $U$,
respectively. Now $G$ misses $X\times\{e_0\}$, so it stays open.
The set $H\cup\{a\}$ is open and contains $D$. $\blacksquare$
