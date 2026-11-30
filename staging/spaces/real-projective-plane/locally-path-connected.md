---
value: true
status: lean
lean: TopologyByExample.RealProjectivePlane.locallyPathConnectedSpace
---
The space $E = \mathbb{R}^3 \setminus \{0\}$ is locally path connected: it is open in
$\mathbb{R}^3$, so each point $v \in E$ has a base of open balls inside $E$, and a ball is convex,
hence path connected.

Let $p \in \mathbb{R}P^2$ and let $N$ be a neighbourhood of $p$; we find a path connected open set
$W$ with $p \in W \subseteq N$. Let $q : E \to \mathbb{R}P^2$ be the quotient map, let $U$ be the
interior of $N$, and let $W$ be the path component of $p$ in $U$: the set of points of $U$ joined
to $p$ by a path in $U$. It is path connected and contains $p$. To see that $W$ is open, it is
enough to show that $q^{-1}(W)$ is open in $E$. Let $v \in q^{-1}(W)$. The set $q^{-1}(U)$ is open
and contains $v$, so it contains an open ball $B$ about $v$. For $w \in B$, the segment from $v$ to
$w$ lies in $B$, and its image under $q$ is a path in $U$ from $q(v) \in W$ to $q(w)$; so
$q(w) \in W$. Hence $B \subseteq q^{-1}(W)$, and $q^{-1}(W)$ is open. $\blacksquare$
