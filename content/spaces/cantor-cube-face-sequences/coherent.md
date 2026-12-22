---
value: false
status: lean
lean: TopologyByExample.CubeFaces.not_coherentSpace
---
The points $b_l=b_{0,0,0}(l)$ converge to $z_{0,0}$. So the set $\{z_{0,0}\}\cup\{b_l:l\in\mathbb N\}$ is compact. The
set $C$ is compact too, and both sets are saturated because the space is [$T_1$](t1.md). Their intersection is the
infinite set $B=\{b_l:l\in\mathbb N\}$.

Let $q=q_{0,0,0}$. The point $b_l$ differs from $q$ exactly at the coordinate $\kappa_{l+1}$. So
$O_l=\{y\in C:y(\kappa_{l+1})\ne q(\kappa_{l+1})\}$ is an open subset of $C$ with $O_l\cap B=\{b_l\}$. Hence $B$ is an
infinite discrete subspace of $C$, and it is not compact. $\blacksquare$
