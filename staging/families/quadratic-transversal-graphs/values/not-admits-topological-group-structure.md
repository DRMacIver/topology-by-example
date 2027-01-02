---
property: admits-topological-group-structure
value: false
when: [unreflected]
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.not_admitsTopologicalGroup
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.not_admitsTopologicalGroup F D L J'
---
Suppose that $X$ is a topological group. By homogeneity we can transport the group structure along a homeomorphism that maps $0$ to the neutral element, so we may assume that $0$ is neutral. For $x\in X$ the left translation by $x$ is a
homeomorphism that maps $0$ to $x$. By [unique homogeneity](uniquely-homogeneous.md) it is $T_x$. So the product of $x$ and $y$ is $T_x(y)$.

Fix $l\in L$. For $n\in\mathbb N$ put $p=(n,l)$ and let $s_n,t_n\in X$ be the points with
$$
\pi_*(s_n)=(0,(0,e_p\chi_1,0)),\qquad \pi_*(t_n)=(0,(0,0,e_p\chi_1)).
$$
By the choice of $\lambda$ we have $\upsilon(s_n)=\upsilon(t_n)=0$, so $s_n\to0$ and $t_n\to0$. By continuity the products $T_{s_n}(t_n)$ tend to $0$. But
$$
\upsilon(T_{s_n}(t_n))=\beta(m(s_n),m(t_n))=e_p\chi_1
$$
has norm $1$ for all $n$. This is a contradiction. $\blacksquare$
