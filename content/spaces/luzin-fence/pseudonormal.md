---
value: true
status: lean
lean: TopologyByExample.LuzinFence.pseudonormal
---
Let $C,D$ be disjoint closed sets with $C$ countable.
If $C$ contains $(x,e_n)$ or any point of $\{x\}\times B_n$,
it contains all of $\{x\}\times B_n$, since every neighbourhood of
each point of that block meets $C$. This contradicts countability.
If $a\in C$, then $X\times\{e_0\}\subseteq C$, again impossible.
Hence $C=F\times\{t\}$ where the preimage $F$ of $C$ under the
[closed embedding](results/closed-rim.md) is countable and closed in $X$.

Every neighbourhood of $t$ contains some $T_m$, which in turn contains
the closure of $T_{m+1}$ since the points outside $T_m$ have basic
neighbourhoods missing $T_{m+1}$. Also $X$ is
[pseudonormal](../luzin-traces/pseudonormal.md) and
[zero-dimensional](../luzin-traces/zero-dimensional.md).
Apply [separation in a product slice](../../theorems/pseudonormal-zero-dimensional-product-slice.md)
to the open set $U=(X\times T_1)\setminus D$ in the product.
Obtain disjoint open sets $G,H$ there containing $C$ and the complement
of $U$, respectively.

Since $G\subseteq U$, it misses $X\times\{e_0\}$ and stays open
in the larger space. Now $G$ and $H\cup\{a\}$ are disjoint open
neighbourhoods of $C$ and $D$. $\blacksquare$
