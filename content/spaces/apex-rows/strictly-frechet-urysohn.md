---
value: true
status: lean
lean: TopologyByExample.ApexRows.strictlyFrechet
---
## Proof

Suppose $x\in\overline{A_n}$ for every $n$. At an isolated point
choose $x$ each time. At $x=t_i$ choose from $A_n$ either the limit
$t_i$ or a point $d_{i,m}$ with $m\ge n$. The choices converge to $t_i$.

At $x=p$ choose from $A_n$ either $p$ or an isolated point on a row
not used in previous choices. This is possible because a neighbourhood
of $p$ can omit all the finitely many rows already used and all row
limits. Every neighbourhood of $p$ contains the selected points from
all but finitely many rows, so the sequence converges to $p$.
$\blacksquare$
