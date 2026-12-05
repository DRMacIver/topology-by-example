---
value: true
status: lean
lean: TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous. On each link $L_n = \{g_n, g_{n+1}\} \cup I_n$, any two points have intersecting open neighbourhoods because every open neighbourhood of a point of $L_n$ misses only finitely many points of the infinite set $I_n$. Since $\mathbb{R}$ is Hausdorff, $f$ is constant on each $L_n$. In particular $f(g_{n+1}) = f(g_n)$ for all $n \in \mathbb{Z}$, so by induction along $\mathbb{Z}$ the function $f$ is constant on all of $X$. $\blacksquare$
