---
value: true
status: lean
lean: TopologyByExample.CofiniteNatChain.stronglyConnectedSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous. First, for each $n \in \mathbb{Z}$, any two points of the link $L_n = \{g_n, g_{n+1}\} \cup I_n$ have intersecting open neighbourhoods in $X$: every open neighbourhood of a point in $L_n$ misses only finitely many points of the infinite set $I_n$. Since $\mathbb{R}$ is Hausdorff, $f$ is constant on each link $L_n$.

In particular, $f(g_{n+1}) = f(g_n)$ for all $n \in \mathbb{Z}$. By induction in both directions along $\mathbb{Z}$, $f(g_n) = f(g_0)$ for every $n \in \mathbb{Z}$, and hence $f(x) = f(g_0)$ for every $x \in X$. Therefore $X$ is strongly connected. $\blacksquare$
