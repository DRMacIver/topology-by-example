---
name: 'Choosing Luzin sites to control maps between axes'
kind: general
axioms: [ch]
concerns:
  properties: [rigid, fixed-point-property, punctiform]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.Selection.family
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
There is a set $L\subseteq(-1,1)$ satisfying the
[Luzin condition](luzin-resolution-sites.md), with subsets
$E_i$ indexed by all $i\subseteq\mathbb R$. Each of these sets
meets every nonempty open subinterval uncountably.

Write $A_L$ for the [midpoint axis](resolved-prism-axis-fixed.md)
and $\tau$ for position. For every $i,j$, every continuous
$g:A_L\to\mathbb R$ and every nonempty open $U\subseteq(-1,1)$
there are uncountably many $y\in E_j\cap U$ with both properties below.

1. If $i\ne j$ then $y\notin E_i$.
2. If some $p$ satisfies $g(p)=y$ and $\tau(p)\ne y$, then some such
   $p$ has $\tau(p)\notin E_i$.

## Proof

Under CH there is a [Luzin set](../axioms/exists-luzin-set.md).
Choose $L$ by [placing sites throughout](luzin-resolution-placement.md)
$(-1,1)$. The axis $A_L$ is separable by
[hereditary separability](resolved-prism-hereditary-separability.md)
of the resolution. Continuous real functions are determined by their
values on a fixed countable dense set, so there are at most
$\mathfrak c$ of them. There are at most $\mathfrak c$ open patches
$U$ by second countability of the ordinary line.

Enumerate by $\omega_1$ the tests
$$
(g,U,r,b,s),\qquad r,b,s\in\mathbb R.
$$
The labels $r,b$ will select the members of the family.
The label $s$ repeats each choice uncountably often.

At each stage choose a fresh $y\in L\cap U$ avoiding all previously
forbidden positions and all values $g(p_t)$ for previously chosen
sites $t$. The exclusions are countable. If $g(p_t)=y$ for some
$t\ne y$, choose one such $t$ and forbid it permanently. By the
exclusions this never forbids a previously selected site. Thus no
chosen site is ever forbidden.

For $i\subseteq\mathbb R$, keep in $E_i$ the chosen sites whose
labels satisfy $b=\mathbf 1_i(r)$. Given $i,j$, take $r$ in their
symmetric difference when they differ, and any real $r$ otherwise.
Fix $b=\mathbf 1_j(r)$, and vary $s$ with the given $g,U$.
The resulting sites are distinct and belong to $E_j$, and when
$i\ne j$ they are absent from $E_i$. Any forbidden preimage is
absent from every member. This proves both conditions and the
required abundance in every open patch.
$\blacksquare$
