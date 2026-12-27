---
name: Simultaneous realization at a common height
order: 4
when: [prepared]
status: lean
lean: TopologyByExample.PowerRows.simultaneous
---
## Statement

Suppose $M$ satisfies [simultaneous decisions](../index.md). Let $Q$ be
a countable family of $n$-tuples of realizable conditions whose cones
all have the same height $d$. There is $b<\omega_1$ with the following
property.

Take distinct indices $i_1,\ldots,i_n>b$. If every tuple of conditions
realized by $(u_{i_1},\ldots,u_{i_n})$ is coordinatewise compatible
with some member of $Q$, then these rows together realize a member
of $Q$.

## Proof

For a tuple $p$ of realizable conditions let $Q_p$ consist of those
members of $Q$ compatible with $p$ in each slot. Only countably many
different $Q_p$ can arise. Indeed, there are countably many height-$d$
cones used in $Q$. A requirement of $p$ is irrelevant if its cone
misses them all. Otherwise, if its height is at most $d$, its cone is
an ancestor of one of them, with only countably many possibilities.
If its height is greater than $d$, it meets only one of the height-$d$
cones and the bit it prescribes suffices to determine any conflict.
Finitely many such tests determine $Q_p$.

Choose a common upper bound $b$ for the stages after which simultaneous
decisions apply to these families $Q_p$. Visit the slots in increasing
order of $i_k$. At each step maintain that **for every** tuple $p$
realized by the given rows there is a member of $Q_p$ already realized
in all visited slots. This holds initially by hypothesis.

At slot $k$, fix such a $p$. Retain the members of $Q_p$ realized on
the visited slots and project to slot $k$. The row $u_{i_k}$ decides
this family. If it realizes a condition incompatible with the entire
projection, add that condition to $p_k$. The enlarged tuple is still
realized, so the induction hypothesis supplies a member of the
projection compatible with this condition, a contradiction. Thus
$u_{i_k}$ realizes a member of the projection. This proves the
induction step. After all slots have been visited, take the tuple
of empty conditions. $\blacksquare$
