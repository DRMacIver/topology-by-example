---
name: The function that describes the neighbourhoods of the new point
order: 1
status: lean
lean: TopologyByExample.SharpGraphs.JoinedGraph.height_spec
---
## Statement

The function $\varphi\colon A_q\to\mathbb R$ is continuous and positive, and its infimum is $0$. For every homeomorphism $f$ of $A_q$ and every $\varepsilon>0$ there is a $\delta>0$ such that
$\varphi(f(x))<\varepsilon$ for all $x\in A_q$ with $\varphi(x)<\delta$.

## Proof

The map $p$ is continuous by the definition of the topology, so the terms of the series are continuous, and the series converges uniformly. For every $x$ there is an $n$ with $\|p(x)-p(c_n)\|<1$, because $(c_n)$ is dense. So $\varphi(x)>0$.

*The infimum.* For $m\in\mathbb N$ there is a [point](../../../families/quadratic-transversal-graphs/values/not-compact-open-homeo-group.md) $s_{0,m}\in A_q$ for which $p(s_{0,m})$ has the constant function $1$ as entry with index $m$ and no other nonzero entry. Let $n\in\mathbb N$. For all but finitely many $m$ the entry of $p(c_n)$
with index $m$ is $0$, so $\|p(s_{0,m})-p(c_n)\|\ge1$. Hence each term of the series for $\varphi(s_{0,m})$ vanishes for large $m$. By uniform convergence $\varphi(s_{0,m})\to0$.

*Homeomorphisms.* By the description of the [homeomorphisms](../../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md) of $A_q$ there is a vector $v$ with $p(f(x))=p(x)+v$ for all $x$. So
$\|p(f(x))-p(y)\|=\|p(x)-p(f^{-1}(y))\|$ for all $x$ and $y$. Let $\varepsilon>0$. Choose $n_0$ with $\sum_{n>n_0}2^{-n}<\varepsilon/4$. For each $n\le n_0$ choose an index $k(n)$ with
$\|p(c_{k(n)})-p(f^{-1}(c_n))\|<\varepsilon/8$. For $n\le n_0$ and $x\in A_q$ we get
$$
1-\|p(f(x))-p(c_n)\|=1-\|p(x)-p(f^{-1}(c_n))\|\le1-\|p(x)-p(c_{k(n)})\|+\tfrac\varepsilon8\le2^{k(n)}\varphi(x)+\tfrac\varepsilon8 .
$$
Since $\sum_n2^{-n}=2$, it follows that $\varphi(f(x))\le c\,\varphi(x)+\varepsilon/4+\varepsilon/4$ with the constant $c=\sum_{n\le n_0}2^{k(n)-n}$. So $\delta=\varepsilon/(2c)$ has the required property. $\blacksquare$
