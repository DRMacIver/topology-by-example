---
value: false
status: lean
lean: TopologyByExample.SplitRationals.not_coherentSpace
lean_proof: TopologyByExample.SplitRationals.not_coherentSpace required_pos_ch
---
The ray $\{h<1\}$ is positive by the [interval argument](index.md).
Take a branch $B$ [detecting it](results/branch-system.md) and two
distinct points $u,v\in U_B$. Every neighbourhood of either point
contains all but finitely many points of $B$, as in the proof of
[core-compactness](core-compact.md). Hence $L_B\cup\{u\}$ and
$L_B\cup\{v\}$ are compact. Both are saturated since the space is
[$T_1$](t1.md). Their intersection $L_B$ is infinite and discrete,
as deleting $B$ may retain any one lower point. Thus the intersection
is not compact. $\blacksquare$
