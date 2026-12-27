---
name: 'Finite selections with countable remainder'
order: 10
when: [compact]
status: lean
lean: TopologyByExample.CountableDeletion.countable_remainder
---
## Statement

If $X$ is compact, every open cover of $X'$ has finitely many members
whose union misses only countably many points.

## Proof

For each point $x$ choose a member $U_x$ of the cover containing $x$
and an open neighbourhood $V_x$ in $X$ with $V_x\setminus U_x$
countable. Choose finitely many $V_x$ covering $X$. The corresponding
$U_x$ can miss only points in the finitely many countable differences. $\blacksquare$
