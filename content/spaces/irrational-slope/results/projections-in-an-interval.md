---
name: Points with both projections in an open interval form a connected set
status: lean
lean: TopologyByExample.IrrationalSlope.isPreconnected_overInterval
order: 3
---
## Statement

For $a, b \in \mathbb{R}$, the set $S = \{p \in X : a < \pi_0(p) \le \pi_1(p) < b\}$ is connected.

## Proof

The set $S$ is open in $X$: at any $p \in S$, choose $\varepsilon > 0$ small enough that $(\pi_0(p) - \varepsilon, \pi_0(p) + \varepsilon)$ and $(\pi_1(p) - \varepsilon, \pi_1(p) + \varepsilon)$ both lie in $(a, b)$. Every point of $N_\varepsilon(p)$ other than $p$ lies on the axis, where its two projections coincide and fall in $(a, b)$, so $N_\varepsilon(p) \subseteq S$.

Let $U$ and $V$ be nonempty sets open in $S$. Since $S$ is open in $X$, both $U$ and $V$ are open in $X$. Choose $p \in U$ and $p' \in V$, and take $\eta > 0$ small enough that $N_\eta(p) \subseteq U$, $N_\eta(p') \subseteq V$, and the $\eta$-intervals around $\pi_0(p)$ and $\pi_0(p')$ lie in $(a, b)$.

By the [projection approximation argument](closures-meet.md), there is a point $q \in X$ whose two projections $\pi_0(q) \le \pi_1(q)$ lie within $\eta$ of $\pi_0(p)$ and $\pi_0(p')$, one near each. Both projections therefore lie in $(a, b)$, so $q \in S$. By the [closure criterion for basic neighbourhoods](closure-of-neighbourhoods.md), $q$ belongs to the closures in $X$ of both $N_\eta(p) \subseteq U$ and $N_\eta(p') \subseteq V$. Hence the closures of $U$ and $V$ in $S$ meet at $q$. Since no two disjoint nonempty clopen subsets of $S$ can exist, $S$ is connected. $\blacksquare$
