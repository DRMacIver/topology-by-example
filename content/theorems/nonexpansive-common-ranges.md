---
name: 'A nonexpansive map preserves distances on the intersection of its ranges'
kind: general
concerns:
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.PlanarLipschitz.isometric_on_all_ranges
---
## Statement

Let $f:X\to X$ be a nonexpansive map of a
[compact](../properties/compact.md) metric space, so that
$d(f(x),f(y))\le d(x,y)$ for all $x,y$. Then $f$ preserves the
distance between any two points in $\bigcap_{n\ge0} f^n(X)$.

In particular, if $A\subseteq f(A)$ then $f$ preserves distances
on $A$, even if $A$ is not closed.

## Proof

Take $x,y$ in the intersection. For each $n$ choose preimages
$u_n,v_n$ with $f^n(u_n)=x$ and $f^n(v_n)=y$.
Given $\varepsilon>0$, compactness of $X^2$ gives $i<j$ with
$d(u_i,u_j)<\varepsilon$ and $d(v_i,v_j)<\varepsilon$.

Put $u=f^{i+1}(u_j)$ and $v=f^{i+1}(v_j)$. Nonexpansion gives
$d(u,f(x))<\varepsilon$ and $d(v,f(y))<\varepsilon$.
But $f^{j-i-1}$ sends $u,v$ to $x,y$, hence
$$
d(x,y)\le d(u,v)<d(f(x),f(y))+2\varepsilon.
$$
Let $\varepsilon$ decrease to zero. For the final assertion,
$A\subseteq f(A)$ gives $A\subseteq f^n(X)$ for every $n$ by
induction. $\blacksquare$
