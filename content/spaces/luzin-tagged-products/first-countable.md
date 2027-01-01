---
value: true
status: lean
lean: TopologyByExample.QuasiTwins.firstCountable
lean_proof: TopologyByExample.QuasiTwins.firstCountable (TopologyByExample.QuasiTwins.sites_thin required_pos_exists_2d_luzin_2d_set)
---
At $x$ every $T_i(x)$ is proper, since $t_x<1$. Thus only
[countably many labels](../../theorems/luzin-thin-product-labels.md)
from $A$ fit all its letter sets. In forming a local base, it suffices
to exclude tags on these labels. If $a_i\notin T_i(x)$, then
$T_i(y)\subseteq T_i(x)$ already excludes either tag on $a$ at $y$.

There are countably many finite exclusions on the remaining labels.
Combine these with the first $n$ letter tests and the parameter bound
$t_y<t_x+1/(n+1)$ for $n\in\mathbb N$. This gives a countable base
at $x$. $\blacksquare$
