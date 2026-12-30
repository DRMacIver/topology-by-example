---
value: true
status: lean
lean: TopologyByExample.BranchHedgehog.locally_contractible
---
## Proof

The [radial homotopy](contractible.md) satisfies
$H_s\circ H_t=H_{st}$. Thus the
[unit interval action](../../theorems/unit-interval-action-contractible-neighbourhoods.md)
provides a basis of open contractible neighbourhoods at the root.

At a point of positive height $t$ on arm $w$, use
$p_w^{-1}((a,b))$ for $0<a<t<b$. These are open and form a
neighbourhood basis since $a_w$ is continuous. Each is
homeomorphic to $[0,1]\cap(a,b)$ via $p_w$, an interval
and hence contractible. $\blacksquare$
