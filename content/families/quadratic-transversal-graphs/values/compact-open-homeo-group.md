---
property: compact-open-homeo-group
value: true
when: [finite-rows, unreflected]
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.compactOpen
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.compactOpen F D L J'
---
We show that $(f,y)\mapsto f(y)$ and $(f,y)\mapsto f^{-1}(y)$ are continuous on $\mathrm{Homeo}(X)\times X$ for the compact-open topology, and use the criterion on
[jointly continuous evaluation](../../../theorems/joint-evaluation-homeomorphism-group.md).

For a homeomorphism $f$ let $m_f=m(f(0))$. By the description of the [homeomorphisms](uniquely-homogeneous.md) we have
$$
\pi_*(f(y))=\pi_*(y)+\pi_*(f(0)),\qquad \upsilon(f(y))=\upsilon(y)+\beta(m_f,m(y))+\upsilon(f(0)).\tag{1}
$$
The map $f\mapsto f(y)$ is continuous for every $y\in X$. In particular $f(0)$ and $m_f$ depend continuously on $f$.

*A compact set that controls $\beta$.* For $p\in\mathbb N\times L$ let $s_p,t_p\in X$ be the points with
$$
\pi_*(s_p)=(0,(0,e_p\chi_1,0)),\qquad \pi_*(t_p)=(0,(0,0,e_p\chi_1)).
$$
By the choice of $\lambda$ we have $\upsilon(s_p)=\upsilon(t_p)=0$. For fixed $l$ the sequences $s_{n,l}$ and $t_{n,l}$ tend to $0$ as $n\to\infty$. As $L$ is
finite, the set $C$ consisting of $0$ and all $s_p$ and $t_p$ is compact. For $c=(a,u,v)\in M$ we have
$$
\beta(c,m(s_p))=e_pv_p,\qquad \beta(c,m(t_p))=e_pu_p .
$$
So if $\|\beta(c,m(x))\|\le\varepsilon$ for all $x\in C$, then all entries of $u$ and $v$ have norm at most $\varepsilon$. Then
$\|\beta(c,c')\|\le2\varepsilon$ for all $c'\in M$.

*Uniform convergence.* Let $f$ be a homeomorphism and $\varepsilon>0$. By (1) we have for $x\in C$
$$
\beta(m_g-m_f,m(x))=\big(\upsilon(g(x))-\upsilon(f(x))\big)-\big(\upsilon(g(0))-\upsilon(f(0))\big).
$$
If $g$ is close to $f$ in the compact-open topology, then $\upsilon\circ g$ is uniformly close to $\upsilon\circ f$ on the compact set $C$. So there is a neighbourhood of $f$ such that the
right-hand side has norm at most $\varepsilon$ for all $g$ in it and all $x\in C$. For these $g$ we have $\|\beta(m_g,c')-\beta(m_f,c')\|\le2\varepsilon$ for
all $c'\in M$. Since $\beta(m_f,\cdot)$ is continuous, it follows that $(g,c')\mapsto\beta(m_g,c')$ is continuous on $\mathrm{Homeo}(X)\times M$.

*Conclusion.* By (1) the map $(f,y)\mapsto f(y)$ is continuous. For the inverse (1) gives
$$
\pi_*(f^{-1}(y))=\pi_*(y)-\pi_*(f(0)),\qquad \upsilon(f^{-1}(y))=\upsilon(y)-\upsilon(f(0))-\beta\big(m_f,m(y)-m_f\big),
$$
and this is continuous in $(f,y)$ as well. $\blacksquare$
