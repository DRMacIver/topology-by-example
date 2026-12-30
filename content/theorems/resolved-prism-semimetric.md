---
name: 'Midpoints of a Luzin resolution obstruct semimetrizability'
kind: general
concerns:
  properties: [semimetrizable, symmetrizable, first-countable]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.not_semiMetric
---
## Statement

Assume $E\subseteq[-1,1]$ is uncountable and satisfies the
[Luzin condition](luzin-resolution-sites.md). In the
[resolved prism](resolved-prism.md), for $|a|\le1$ write $p_a$ for the point
over $(a,0,0)$ with $z_a=0$ if $a\in E$, and the unique point
there otherwise. No subspace $Y$ containing every $p_a$ is
[semimetrizable](../properties/semimetrizable.md).

## Proof

The ordinary positions $\mathbb R\setminus E$ are dense.
Indeed every open interval contains a copy of the Cantor set,
which is uncountable and nowhere dense. Its intersection with
$E$ is countable.

Suppose $Y$ has neighbourhood bases $(B_n(p))_{n\in\mathbb N}$
with $q\in B_n(p)$ if and only if $p\in B_n(q)$. Put
$$
S_n=\{x\in E:B_n(p_x)\subseteq\{q\in Y:|z_x(q)|<1/2\}\}.
$$
These sets cover $E$. For some $n$ the set $S_n$ is uncountable,
so $\operatorname{int}_{\mathbb R}\overline{S_n}$ is nonempty by
the Luzin condition. Take an ordinary position $a$ in this interior.

At $p_a$ the projection alone tests convergence. Hence $B_n(p_a)$
contains $p_x$ for all $x$ close enough to $a$. There are such
$x\in S_n$ with $|\sin(1/(x-a))|>1/2$, by density and oscillation.
Symmetry now gives $p_a\in B_n(p_x)$. But
$$
|z_x(p_a)|=|\sin(1/(a-x))|>1/2,
$$
contrary to the choice of $S_n$. $\blacksquare$
