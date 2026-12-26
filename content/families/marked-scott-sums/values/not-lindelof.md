---
property: lindelof
value: false
when: [full]
status: lean
lean: TopologyByExample.MarkedScottSum.not_lindelof_all
---
When $A=C$, every support is a discrete subspace of $C$ by the
isolation requirement. It is [closed in $C$](../results/closed-graph.md),
so it is compact and therefore finite.

For each $S\in P_A$ the set of allowed supports contained in $S$
is [open](../results/avoidance.md), since $C\setminus S$ meets each
support in a finite set. These open sets cover $P_A$. Each contains
only finitely many singleton supports, so no countable subfamily can
cover all the singleton supports. The closed summand $P_A$ is thus
not Lindelöf. $\blacksquare$
