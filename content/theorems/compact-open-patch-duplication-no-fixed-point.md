---
name: 'Lifting a self-map to swap the copies of a unique fixed point'
kind: general
concerns:
  properties: [fixed-point-property]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.no_fixed_point_property
---
## Statement

In [duplication in compact open patches](compact-open-patch-duplication.md),
suppose a continuous self-map $f$ of $M$ has a unique fixed
point $a=i(p)$ and $f[M\setminus\{a\}]$ misses $i[P]$. Then
$X$ fails the [fixed-point property](../properties/fixed-point-property.md).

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
