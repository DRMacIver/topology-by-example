---
name: Fundamental groups after keeping one point in each outer copy
kind: general
concerns:
  operators: [cocountable-copies]
  properties: [torsion-free-fundamental-group, abelian-fundamental-group]
status: lean
lean: TopologyByExample.CocountableCopies.Pointed.fundamental
---
## Statement

Let $p\in X$. In the space of [cocountable copies](../operators/cocountable-copies.md)
of $X$, keep the central copy and just the point $t_r=s_r(p)$ in
each outer copy $r\in\mathbb{R}$. Write $Y$ for this subspace.
The central inclusion $i:X\to Y$ induces an isomorphism
$\pi_1(X,x)\to\pi_1(Y,i(x))$ for every $x\in X$.

## Proof

Composing $i$ with the inclusion of $Y$ in the full space of
cocountable copies [induces an isomorphism](cocountable-copies-fundamental-groups.md).
Thus $i_*$ is injective.

For surjectivity, let $\gamma$ be a loop at $i(x)$. Let $q:Y\to X$
send $i(a)$ to $a$ and each $t_r$ to $p$. The interval is separable,
so [projection gives a continuous loop](cocountable-copies-projection.md)
$q\circ\gamma$ at $x$.

Put $\delta=i\circ q\circ\gamma$. A homotopy from $\gamma$ to $\delta$
keeps $\gamma$ until the final instant, when it takes the value
$\delta$. It fixes the endpoints. For continuity at the final instant,
let $U$ be open in $Y$ and contain $\delta(s)$. For all $u$ near $s$,
$\delta(u)$ lies in $U$. Then $\gamma(u)$ also lies in $U$, since
either the two values agree or $\delta(u)=i(p)$ and every neighbourhood
of $i(p)$ contains every $t_r$. Thus $[\gamma]=i_*[q\circ\gamma]$.
$\blacksquare$
