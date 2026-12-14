---
value: false
status: lean
lean: TopologyByExample.CountableDeletionApex.not_radialSpace
---
The point $0$ lies in the closure of $X \setminus \{0\}$, since every open set containing a real point is uncountable. Suppose a family $(x_s)_{s \in S}$ in $X \setminus \{0\}$, indexed by a well-ordered set $S$, converges to $0$. For each rational $q > 0$ the set $[0, q)$ is open, so there is $s_q \in S$ with $x_t \in [0, q)$ for all $t \ge s_q$. The countable set $A = \{x_{s_q}\}$ is [closed](countable-sets-closed.md) and does not contain $0$, so there is $b \in S$ with $x_t \notin A$ for all $t \ge b$; hence $s_q < b$ for every $q$. Then $x_b$ lies in every $[0, q)$, so $x_b = 0$, a contradiction. $\blacksquare$
