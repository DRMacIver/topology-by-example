---
name: Spaces with small exchanges are strongly 2-homogeneous
kind: general
status: lean
lean: TopologyByExample.FanSwap.Swappable.stronglyTwoHomogeneous
concerns:
  properties: [t1, strongly-2-homogeneous]
---
## Statement

A space $X$ has *small exchanges* if for any two different points $p,q\in X$ and all neighbourhoods $U$ of $p$ and $V$ of $q$ there is a homeomorphism $h$ of $X$ with $h(p)=q$ and $h(q)=p$ such that every point $x$ with $h(x)\neq x$ satisfies
$$
x\in U\text{ and }h(x)\in V,\qquad\text{or}\qquad x\in V\text{ and }h(x)\in U .
$$
Every [T₁](../properties/t1.md) space with small exchanges is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

Let $x_1\ne x_2$ and $y_1\ne y_2$ be points of $X$. There is a homeomorphism $h$ with $h(x_1)=y_1$, namely the identity if $x_1=y_1$, and an exchange otherwise. Then $h(x_2)\ne y_1$. The set $W=X\setminus\{y_1\}$ is open and contains $h(x_2)$ and $y_2$. If $h(x_2)=y_2$, let $k$ be the identity. Otherwise let $k$ be an exchange of $h(x_2)$ and $y_2$ for the
neighbourhoods $U=V=W$. Then $k$ fixes $y_1$. So $k\circ h$ maps $x_1$ to $y_1$ and $x_2$ to $y_2$. $\blacksquare$
