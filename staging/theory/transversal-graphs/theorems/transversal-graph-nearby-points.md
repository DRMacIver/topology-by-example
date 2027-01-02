---
name: Points of a transversal graph near a given point
kind: general
status: lean
lean: TopologyByExample.SharpGraphs.exists_near
concerns:
  properties: [contains-cantor-set]
---
## Statement

Let $B_k\subseteq V$ and $\lambda\colon V\to U$ be subspaces and a linear map as in the
[construction of transversal graphs](transversal-graph-construction.md) for a function $Q\colon M\to U$. Suppose that
$$
Q(a+c)=Q(a)+Q(c)+\beta(a,c),\qquad Q(ta)=t^2Q(a)\qquad(a,c\in M,\ t\in F)
$$
for a function $\beta\colon M\times M\to U$ that is continuous in the second variable. Let $R\subseteq K$ and let $X\subseteq E$ be the
set of all $e$ with $\upsilon(e)=Q(m(e))+\lambda(\pi_*(e))$ such that
$$
\pi_k(e)\in B_k\ \text{ for } k\in K\setminus R,\qquad \pi_k(e)\in B_k\cup(B_k+\theta)\ \text{ for } k\in R .
$$
Let $e\in E$ and $0<\delta\le1$. Then there are $r\in[0,1]$ and $x\in X$ such that $\upsilon(x)=\upsilon(e)$ and, for every $k\in K$,
$$
\pi_k(x)=\pi_k(e)+\big((0,\chi_{\delta r},0,0,0),0\big)\in B_k .
$$

## Proof

Choose a continuous injection $j\colon\{0,1\}^{\mathbb N}\to[0,1]$, for example onto the middle-thirds Cantor set. Let $\varphi(z)$
be the point that arises from $e$ by adding $\chi_{\delta j(z)}$ to the second entry of each visible coordinate. As $\|\chi_s-\chi_t\|=|s-t|$, the map $t\mapsto\chi_t$ is an isometric
embedding. So $\varphi$ is continuous and all maps $\pi_k\circ\varphi$ are injective. By the third property in the construction there
is a $z$ with $\pi_k(\varphi(z))\in B_k$ for all $k$ and $\upsilon(\varphi(z))=Q(m(\varphi(z)))+\lambda(\pi_*(\varphi(z)))$. Take
$x=\varphi(z)$ and $r=j(z)$. $\blacksquare$

For $\delta\to0$ the visible coordinates of $x$ tend to those of $e$, uniformly in $k$. In particular,
every point $(w,c)\in W^5\times M$ is a limit of points of $\pi_k(X)$.
