---
name: Oscillating functions on compact locally connected spaces
kind: general
status: lean
lean: TopologyByExample.not_locallyConnectedSpace_of_oscillation
concerns:
  properties: [locally-connected]
---
## Statement

Let $X$ be a [compact](../properties/compact.md) space, and let $\delta,g\colon X\to\mathbb R$ be continuous functions such that $g(x)=g(y)$ whenever $\delta(x)=\delta(y)>0$. Let $u\ne v$ be real numbers such that for every $\varepsilon>0$ there are points $x$ and $y$ with $0<\delta(x),\delta(y)<\varepsilon$, $g(x)=u$ and $g(y)=v$. Then $X$ is not [locally connected](../properties/locally-connected.md).

## Proof

For each $n\in\mathbb N$ choose $x_n$ with $0<\delta(x_n)<\frac1{n+1}$ and $g(x_n)=u$. Since $X$ is compact, the sequence $(x_n)$ has a cluster point $z$. By continuity $\delta(z)\le0$ and $g(z)=u$. So $U=\{x:g(x)\ne v\}$ is an open neighbourhood of $z$.

Let $W\subseteq U$ be a neighbourhood of $z$. We show that $W$ is not connected. There is $n$ with $x_n\in W$. Choose $y$ with $0<\delta(y)<\delta(x_n)$ and $g(y)=v$. By hypothesis every point $x$ with $\delta(x)=\delta(y)$ satisfies $g(x)=v$, so it is not in $U$. Hence $W$ is the union of the disjoint relatively open sets $\{x\in W:\delta(x)<\delta(y)\}$ and $\{x\in W:\delta(x)>\delta(y)\}$. The first set contains $z$, and the second contains $x_n$. So $z$ has no connected neighbourhood contained in $U$. $\blacksquare$
