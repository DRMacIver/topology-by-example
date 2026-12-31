---
name: 'A space with duplicated points fails the fixed-point property if a self-map of the base has a unique fixed point that is duplicated and maps no other point to a duplicated point'
kind: general
concerns:
  properties: [fixed-point-property]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.no_fixed_point_property
---
## Statement

Let $X$, $\pi:X\to M$, $i:P\to M$ and the copies $o[M]$, $e[P]$ be as in
[duplication in compact open patches](compact-open-patch-duplication.md). Suppose that a continuous map
$f:M\to M$ has exactly one fixed point $a$, that $a=i(p)$ for some $p\in P$,
and that $f[M\setminus\{a\}]$ misses $i[P]$. Then $X$ does not have the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Define $g:X\to X$ by sending $o(a)$ to $e(p)$ and every other
$z$ to $o(f(\pi(z)))$. This swaps the two copies of $a$, and
any fixed point would have to lie over $a$.

To verify continuity, choose a compact open $L$ containing $p$.
For any chart $s_K$, the composite $g\circ s_K$ equals
$o\circ f$ if $p\in K$ and $s_L\circ f$ otherwise. Indeed both
formulas give the ordinary copy of $f(m)$ for $m\ne a$,
and the correct copy at $a$. Thus the inverse image of every
open set under $g$ is open by the chart test. $\blacksquare$
