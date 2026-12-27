---
property: strongly-locally-homogeneous
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_strong_local
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_strong_local I'
---
Fix an [open neighbourhood $W$](../results/barriers.md) of $x$
with gaps arbitrarily close below $x$. Any open neighbourhood $U$
of $x$ inside $W$ contains [some $y<x$](../results/neighbourhoods.md).
Choose $z\notin W$ with $y<z<x$. A homeomorphism $h$ fixing the
complement of $U$ fixes $z$. By [order preservation](../results/order.md)
we have $h(x)>h(z)=z>y$. Thus the homeomorphisms supported in $U$
cannot act transitively on $U$. $\blacksquare$
