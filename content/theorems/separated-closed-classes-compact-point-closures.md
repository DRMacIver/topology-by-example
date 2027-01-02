---
name: 'Compact point closures and closed specialisations in the quotient'
kind: general
concerns:
  properties: [countable-closed-point-separation, compact-point-closures]
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compact_iff
---
## Statement

Suppose $X$ has [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Write $q:X\to Q$ for the quotient map.
Then $X$ has [compact point closures](../properties/compact-point-closures.md)
if and only if every point of $Q$ specialises to a closed point.

## Proof

Compactness of point closures [passes in both directions](kolmogorov-quotient-compact-point-closures.md)
between $X$ and $Q$. Since $Q$ is $T_0$, compact point closures give
[closed specialisations](compact-point-closures-closed-specialisations.md).

Conversely, let $x\in Q$ specialise to a closed point $p$.
It cannot specialise to two distinct closed points. Those points would
have disjoint open neighbourhoods, both containing $x$.
If $y\in\overline{\{x\}}$, a closed specialisation of $y$ is also one of
$x$, so it must be $p$. Thus every open neighbourhood of $p$ contains
$\overline{\{x\}}$. A single member of any open cover suffices, so $Q$ and hence $X$ has
compact point closures. $\blacksquare$

Equivalently, the condition on $Q$ asks that each point closure in $X$
contain a closed class of indistinguishable points. Indeed
$q^{-1}[\overline{\{q(x)\}}]=\overline{\{x\}}$, and closed points of $Q$
correspond precisely to closed classes.
