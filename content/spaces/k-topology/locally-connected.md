---
value: false
status: lean
lean: TopologyByExample.KTopology.not_locallyConnectedSpace
---
We show that the neighbourhood $\mathbb{R} \setminus K$ of $0$ contains no
connected open set containing $0$. Then $0$ has no neighbourhood base of connected
open sets, so the space is not locally connected.

Let $V \subseteq \mathbb{R} \setminus K$ be open with $0 \in V$. As in the proof that
the space is [connected](connected.md), there is $\varepsilon > 0$ with
$(-\varepsilon, \varepsilon) \setminus K \subseteq V$; since $(0, \varepsilon)$ is
uncountable and $K$ is countable, $V$ contains a point $p > 0$. Choose $n$ with
$1/n < p$. Then $1/n \notin V$, since $1/n \in K$.

The sets $V \cap (-\infty, 1/n)$ and $V \cap (1/n, \infty)$ are open, since
Euclidean open sets are open in the K-topology. They are disjoint, their union is
$V$, since $1/n \notin V$, and they are nonempty, containing $0$ and $p$
respectively. So $V$ is not connected. $\blacksquare$
