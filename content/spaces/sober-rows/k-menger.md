---
value: false
status: lean
lean: TopologyByExample.SoberRows.not_kMenger
---
For each $i$ take the
[cover cutting off the $i$th row](nowhere-locally-compact.md)
at successively larger positions. This is an increasing cover by
proper open sets, so every compact subset lies in one member.

Given any finite selections from these covers, choose $j_i$ so
that $p(i,j_i)$ is missed by all selections from the $i$th cover.
The sequence $(i,j_i)$ converges to $(0,0)$ in $X$, since every
nonempty open set contains all sufficiently late rows. Thus
$\{p(0,0)\}\cup\{p(i,j_i):i\in\mathbb N\}$ is compact. None of the
selected open sets contains this compact set. $\blacksquare$
