---
property: compact-open-homeo-group
value: false
when: [infinite-rows]
status: lean
lean: TopologyByExample.SharpGraphs.QuadraticGraph.not_compactOpen
lean_proof: 'TopologyByExample.SharpGraphs.QuadraticGraph.not_compactOpen F D L J'
---
For $p\in\mathbb N\times L$ let $s_p,t_p\in X$ be the points with
$$
\pi_*(s_p)=(0,(0,e_p\chi_1,0)),\qquad \pi_*(t_p)=(0,(0,0,e_p\chi_1))
$$
and all other coordinates $\pi_k$ equal to $0$. By the choice of $\lambda$ we have $\upsilon(s_p)=\upsilon(t_p)=0$. Write $S_p$ and
$T_p$ for the [homeomorphisms](uniquely-homogeneous.md) that map $0$ to $s_p$ and $t_p$. All their signs $\varepsilon_k$ are $1$, so for $y\in X$ with $m(y)=(a,u,v)$ we have in the vector space $E$
$$
S_p(y)=y+s_p+(0,e_pv_p),\qquad T_p(y)=y+t_p+(0,e_pu_p),\tag{1}
$$
where the last terms have all coordinates $\pi_k$ equal to $0$.

*Claim: every neighbourhood $N$ of the identity in the compact-open topology contains $S_p$ and $T_p$ for some common $p$.* We may assume that $N$ consists of the homeomorphisms $f$
with $f(C_i)\subseteq O_i$ for $i=1,\dots,r$, where $C_i\subseteq X$ is compact, $O_i\subseteq E$ is open and $C_i\subseteq O_i$. By compactness there
is a neighbourhood $G$ of $0$ in $E$ with $C_i+G\subseteq O_i$ for all $i$. Choose a neighbourhood $G'$ of $0$ in $E$ and $\varepsilon>0$ such that
$e+(0,u)\in G$ for $e\in G'$ and $u\in U$ with $\|u\|<\varepsilon$.

The topology of $P$ is that of uniform convergence on rows. So there is an $n$ with $s_{n,l},t_{n,l}\in G'$ for all $l\in L$. Fix this $n$. Let
$y\in C=C_1\cup\dots\cup C_r$ and $m(y)=(a,u,v)$. Only finitely many entries of $u$ and $v$ in the row $n$ are nonzero. For $y'$ in a neighbourhood of $y$ the
entries of $m(y')$ in this row differ from those of $m(y)$ by less than $\varepsilon$. Since $C$ is compact, there is a finite set $L'\subseteq L$ such that for all $l\in L\setminus L'$ and $y\in C$ the entries of $u$ and $v$ at
$(n,l)$ have norm less than $\varepsilon$. As $L$ is infinite, there is such an $l$. By (1) we have $S_p(y)-y\in G$ and $T_p(y)-y\in G$ for $p=(n,l)$ and all
$y\in C$. This proves the claim.

Suppose that composition is continuous. Since $f\mapsto f(0)$ is continuous, there is a neighbourhood $N$ of the identity with $\|\upsilon(f(g(0)))\|<1$ for all $f,g\in N$. Choose $p$ for $N$ by the claim. By (1)
$$
\upsilon(S_p(T_p(0)))=\upsilon(S_p(t_p))=e_p\chi_1,
$$
which has norm $1$. This is a contradiction. $\blacksquare$
