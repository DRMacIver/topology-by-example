---
value: false
status: lean
lean: TopologyByExample.ConeTree.not_coherent
---
Write $r$ for the root, $s_n=r(0,n)$ and $t_n=s_n(0,0)$. Every
neighbourhood of $r$ or $s_0$ contains all but finitely many of the
cones $C(s_n)$, so $t_n$ converges to both $r$ and $s_0$.

Adjoining either limit to $\{t_n:n\in\mathbb N\}$ gives a compact
set, saturated since the tree is [$T_1$](t1.md). Their intersection
is the infinite set of the $t_n$ alone. This set is discrete, since
the [basic neighbourhood](first-countable.md) $D_1(t_n)$ lies
inside $C(s_n)$. Hence the intersection is not compact. $\blacksquare$
