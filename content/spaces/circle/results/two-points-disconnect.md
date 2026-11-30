---
name: Removing two points disconnects it
status: lean
lean: TopologyByExample.Circle.not_isPreconnected_compl_pair
order: 5
---
## Statement

The subspace $S^1 \setminus \{1, -1\}$ is not connected.

## Proof

The sets $U = \{z \in S^1 : \operatorname{Im} z > 0\}$ and
$V = \{z \in S^1 : \operatorname{Im} z < 0\}$ are open in $S^1$ and disjoint, and
they contain $i$ and $-i$ respectively. A point $z = a + bi$ of $S^1$ with $b = 0$
has $a^2 = 1$, so it is $1$ or $-1$. So $U$ and $V$ cover $S^1 \setminus \{1, -1\}$,
and they split it into two disjoint nonempty sets open in it. $\blacksquare$
