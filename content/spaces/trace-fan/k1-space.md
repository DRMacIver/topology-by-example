---
value: true
status: lean
lean: TopologyByExample.TraceFan.kOne
lean_proof: "TopologyByExample.TraceFan.kOne (TopologyByExample.TraceFan.exists_good required_pos_ch).choose_spec"
---
Suppose $U$ meets each compact set in a relatively open set. If
$\infty\notin U$ then $U$ is open since its points are isolated.
Otherwise each $A_\alpha\cup\{\infty\}$ is
[compact](results/compact-sets.md), so its intersection with $U$
contains all but finitely many points of $A_\alpha$. Thus $X\setminus U$
is orthogonal and $U$ is open. $\blacksquare$
