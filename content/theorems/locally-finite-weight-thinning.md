---
name: Thinning continuous weights to a locally finite family
kind: general
status: lean
lean: TopologyByExample.locally_finite_weights
---
## Statement

Let $u_i:X\to\mathbb R$ be a sequence of continuous functions on a space
$X$. Suppose every $x\in X$ has $u_i(x)\ge1$ for some $i$. There are
continuous $v_i:X\to\mathbb R$ such that

* every $x$ has $v_i(x)=1$ for some $i$,
* every $x$ has a neighbourhood on which all but finitely many $v_i$
  vanish, and
* $v_i(x)>0$ implies $u_i(x)>0$.

## Proof

Write $c(t)=\min\{1,\max\{0,t\}\}$ and set
$$
v_i(x)=c(2u_i(x))\prod_{k<i}c(3-4u_k(x)).
$$
These functions are continuous, and a positive value requires
$u_i(x)>0$. At the first $i$ with $u_i(x)\ge1/2$ every factor is
one. Choose $k$ with $u_k(x)\ge1$. On the neighbourhood
$\{y:u_k(y)>3/4\}$ the factor indexed by $k$ makes every $v_i$
with $i>k$ vanish. $\blacksquare$
