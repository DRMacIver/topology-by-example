---
value: true
status: lean
lean: TopologyByExample.CompactComplement.locallyInjectivelyPathConnectedSpace
---
The sets $V = \mathbb{R} \setminus ([-n, p] \cup [q, n])$, for $p, q \in \mathbb{Q}$ and $n \in \mathbb{N}$, form an [open base](second-countable.md) of the compact complement topology. We show that every such basic open set $V$ is [injectively path connected](../../properties/injectively-path-connected.md); since these sets form an open base, the space is locally injectively path connected. Let $x, y \in V$ be distinct, and assume without loss of generality that $x < y$ (reversing time $t \mapsto 1 - t$ joins $y$ to $x$).

*Case $-n \le x < y \le n$.* Since $x, y \notin [-n, p] \cup [q, n]$, we must have $p < x < y < q$. Thus the Euclidean segment $[x, y]$ lies in $(p, q) \subseteq V$, and the affine map $t \mapsto (1 - t)x + ty$ on $[0, 1]$ is injective and continuous in the Euclidean topology, hence also in the coarser compact complement topology.

*Case $x < -n$.* Here $(-\infty, x] \subseteq (-\infty, -n) \subseteq V$. Define $\gamma : [0, 1] \to V$ by $\gamma(0) = y$ and $\gamma(t) = x + 1 - 1/t$ for $0 < t \le 1$, so $\gamma(1) = x$. On $(0, 1]$, the values $\gamma(t)$ increase strictly to $x < y = \gamma(0)$, so $\gamma$ is injective. Every neighbourhood of $y$ in the compact complement topology has Euclidean compact (hence bounded) complement and therefore contains all sufficiently negative real numbers, so $\gamma$ is continuous at $0$; it is continuous on $(0, 1]$ because the compact complement topology is coarser than the Euclidean topology. Reversing time gives an injective continuous path in $V$ from $x$ to $y$.

*Case $y > n$.* Here $[y, \infty) \subseteq (n, \infty) \subseteq V$. Define $\gamma : [0, 1] \to V$ by $\gamma(0) = x$ and $\gamma(t) = y - 1 + 1/t$ for $0 < t \le 1$, so $\gamma(1) = y$. On $(0, 1]$, the values $\gamma(t)$ decrease strictly to $y > x = \gamma(0)$, so $\gamma$ is injective, and it is continuous in the compact complement topology by the same argument as in the previous case. $\blacksquare$
