---
name: 'Focal points of path components in the absence of Cantor copies'
kind: general
concerns:
  properties: [countable-closed-point-separation, compact-point-closures, contains-cantor-set, has-focal-point]
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.component
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Suppose $X$ contains no [copy of the Cantor set](../properties/contains-cantor-set.md).
Then every path component has a [focal point](../properties/has-focal-point.md).

## Proof

Write $q:X\to Q$ for the quotient. Each $q(x)$ specialises to a closed
point $r(x)$, since its [closure is compact](kolmogorov-quotient-compact-point-closures.md).
Distinct closed points have disjoint open neighbourhoods. Thus $r(x)$
is unique and the subspace $Y$ of closed points is Hausdorff.

Take a path $\gamma$ in $X$. Applying
[continuity of closed specialisations](closed-specialisations-countable-discrete.md)
to $q\circ\gamma$ on the interval shows that $r\circ\gamma$ is a path
in $Y$. Choosing a representative of each class embeds $Q$ in $X$,
since every open set in $X$ is saturated. Hence $Y$ contains no Cantor
copy, and [every path in it is constant](no-cantor-t2-totally-path-disconnected.md).

For a given path component choose a representative $p$ of this common
closed point. Each point $x$ of the component specialises to $p$. In
particular $x$ can be joined to $p$ by the path that stays at $x$ until
its final instant, so $p$ belongs to the component. $\blacksquare$
