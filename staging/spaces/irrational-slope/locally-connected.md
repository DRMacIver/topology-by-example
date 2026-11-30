---
value: false
status: lean
lean: TopologyByExample.IrrationalSlope.not_locallyConnectedSpace
---
Let $t = (0, 1)$ and $a = \pi_0(t)$. We show that no connected open set $V$ satisfies
$t \in V \subseteq N_1(t)$; then $t$ has no neighbourhood base of connected open sets, and $X$ is
not [locally connected](../../properties/locally-connected.md).

Let $V$ be open with $t \in V \subseteq N_1(t)$; every point of $V$ other than $t$ is on the axis.
Choose $\delta > 0$ with $N_\delta(t) \subseteq V$ and an irrational number $c$ with
$a - \delta < c < a$. Let
$$A = \{(r, 0) \in X : r < c\}, \qquad B = \{t\} \cup \{(r, 0) \in X : r > c\}.$$
Both are open. An axis point $(r, 0)$ with $r < c$ has the neighbourhood $N_{c - r}((r, 0))$,
which consists of axis points $(s, 0)$ with $|s - r| < c - r$, so $s < c$; likewise for the axis
points of $B$. The neighbourhood $N_{a - c}(t)$ lies in $B$: its axis points $(s, 0)$ satisfy
$s > \pi_i(t) - (a - c) \ge c$, since $\pi_1(t) \ge \pi_0(t) = a$. Since $c$ is irrational, no
axis point has first coordinate $c$, so $V \subseteq A \cup B$; and $A \cap B$ is empty. Finally
$V$ meets both: $t \in V \cap B$, and for a rational $r$ with $a - \delta < r < c$ the point
$(r, 0)$ lies in $N_\delta(t) \subseteq V$ and in $A$. So $V$ is the union of the two disjoint
nonempty sets $V \cap A$ and $V \cap B$, open in $V$, and is not connected. $\blacksquare$
