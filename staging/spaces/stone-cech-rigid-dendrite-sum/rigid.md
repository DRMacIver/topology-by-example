---
value: true
status: lean
lean: TopologyByExample.RigidSumStoneCech.rigid
---
Each $D_n$ is [compact, connected and rigid](../../families/rigid-slot-sums/index.md), and these spaces are pairwise not homeomorphic.

*The sets $D_n$ are open and closed in $K$.* They are compact, so they are closed. The function on $Y$ that is $1$ on $D_n$ and $0$ elsewhere has a continuous extension $g\colon K\to[0,1]$. Since $Y$ is dense, $g$ has only the values $0$ and $1$, and the open set $\{g=1\}$ is the closure of $D_n$. So $D_n$ is open.

Let $h$ be a homeomorphism of $K$ and let $n\in\mathbb N$. The set $h(D_n)$ is open and not empty, so it meets the dense set $Y$, and hence some $D_m$. Since $h(D_n)$ is connected and $D_m$ is open and closed, $h(D_n)\subseteq D_m$. Similarly $h^{-1}(D_m)$ is connected and meets $D_n$, so $h^{-1}(D_m)\subseteq D_n$.
So $h$ maps $D_n$ homeomorphically onto $D_m$. Then $m=n$, and $h$ is the identity on $D_n$ because $D_n$ is rigid. As $Y$ is dense, $h$ is the identity. $\blacksquare$
