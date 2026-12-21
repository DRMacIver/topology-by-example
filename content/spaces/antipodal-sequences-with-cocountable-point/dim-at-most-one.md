---
value: true
status: lean
lean: TopologyByExample.AntipodalTip.dimension
---
Given a finite open cover $(U_i)$, take a member $U_j$ containing
$p$ and let $F$ be its complement. The original space $X$ is
[regular](../antipodal-sequences/regular.md) and
[second countable](../antipodal-sequences/second-countable.md),
hence normal. Take a closed shrinking $(C_i)$ in $X$ of the traces
$U_i\cap X$.

Choose a continuous function $f_i:X\to[0,1]$ equal to zero on $C_i$
and one off $U_i$. Since $F$ is countable, we can choose
$t_i\in(0,1)\setminus f_i[F]$. The open sets $V_i=\{f_i<t_i\}$
cover $X$, their closures in $X$ lie in the respective $U_i$, and
their boundaries miss $F$.

Order the indices and remove all earlier closures from each $V_i$.
The resulting open sets are disjoint and cover $F$, since each point
of $F$ belongs to the first $V_i$ whose closure contains it. Adjoin
$U_j$ to the set with index $j$. This gives an open shrinking of the
original cover of multiplicity at most two. $\blacksquare$
