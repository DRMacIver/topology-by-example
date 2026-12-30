---
value: false
status: lean
lean: TopologyByExample.LabelledCylinders.not_paraLindelofSpace
---
Use the [closed discrete set $P$](results/closed-layers.md). The sets
$W_x=X\setminus(P\setminus\{x\})$ form an open cover. Each contains
at most one point of $P$.

Given a locally countable open refinement, choose a member $U_p$
containing each $p\in P$. The choices for different points must be
distinct. By the [expansion result](results/expansion.md) with $G=D$
and $f=0$, there is a word $d$ such that every cylinder at $d$
meets uncountably many $U_p$. Since each neighbourhood of $d$ contains
such a cylinder, this contradicts local countability. $\blacksquare$
