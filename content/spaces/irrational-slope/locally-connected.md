---
value: false
status: lean
lean: TopologyByExample.IrrationalSlope.not_locallyConnectedSpace
---
Let $t = (0, 1)$ and $a = \pi_0(t)$. We show that no connected open set $V$ satisfies
$t \in V \subseteq N_1(t)$; then $t$ has no neighbourhood base of connected open sets, and $X$ is
not [locally connected](../../properties/locally-connected.md).

Let $V$ be open with $t \in V \subseteq N_1(t)$; every point of $V$ other than $t$ lies on the axis. Choose $\delta > 0$ with $N_\delta(t) \subseteq V$ and an irrational number $c$ with $a - \delta < c < a$. Define
$$
A = \{(r, 0) \in X : r < c\}, \qquad B = \{t\} \cup \{(r, 0) \in X : r > c\}.
$$
Both $A$ and $B$ are open. An axis point $(r, 0)$ with $r < c$ has the neighbourhood $N_{c - r}((r, 0))$, which consists of axis points $(s, 0)$ with $|s - r| < c - r$ and hence $s < c$; similarly, every axis point of $B$ has a basic neighbourhood inside $B$. At $t$, the neighbourhood $N_{a - c}(t)$ lies in $B$ because its axis points $(s, 0)$ satisfy $s > \pi_i(t) - (a - c) \ge c$, as $\pi_1(t) \ge \pi_0(t) = a$.

Since $c$ is irrational, no axis point has first coordinate $c$, so $V \subseteq A \cup B$ and $A \cap B = \emptyset$. Moreover $V$ meets both sets: $t \in V \cap B$, and for any rational $r$ with $a - \delta < r < c$ the point $(r, 0)$ lies in $N_\delta(t) \subseteq V$ and in $A$. Thus $V$ is the union of the two disjoint nonempty sets $V \cap A$ and $V \cap B$, both open in $V$, so $V$ is not connected. $\blacksquare$
