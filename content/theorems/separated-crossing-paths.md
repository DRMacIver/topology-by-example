---
name: Paths across a separated overlap
kind: general
concerns:
  properties:
  - simply-connected
  - semilocally-simply-connected
status: lean
lean: TopologyByExample.HomotopyMore.obstruct
---
## Statement

Let $U,V$ be an open cover of a space $X$ and let $L,R$ be disjoint open sets with $U\cap V\subseteq L\cup R$. Suppose $x\in L$ and $y\in R$. If $p$ and $q$ are paths from $x$ to $y$ lying in $U$ and $V$ respectively, then they are not homotopic relative to their endpoints.

## Proof

Suppose $F(s,t)$ is such a homotopy, with $F(0,t)=p(t)$ and $F(1,t)=q(t)$. The sets
$$\{s=0\}\cup F^{-1}(X\setminus V),\qquad \{s=1\}\cup F^{-1}(X\setminus U)$$
are disjoint closed subsets of the unit square. By Urysohn's lemma choose a continuous real function $f$ on the square equal to $0$ on the first and $1$ on the second. Then $K=f^{-1}(1/2)$ maps into $U\cap V$ under $F$.

The sets
$$\{t=0\}\cup (K\setminus F^{-1}(R)),\qquad \{t=1\}\cup (K\setminus F^{-1}(L))$$
are also disjoint and closed, since $F(s,0)=x$ and $F(s,1)=y$. Choose a second continuous real function $g$ equal to $0$ and $1$ on these sets respectively. The two-dimensional intermediate value theorem applied to $f-1/2$ and $g-1/2$ gives a point with $f=g=1/2$, whereas on $K$ the function $g$ takes only the values $0$ and $1$. $\blacksquare$
