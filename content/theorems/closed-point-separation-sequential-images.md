---
name: 'Compact closures of images of compact sequential spaces via the Kolmogorov quotient'
kind: general
concerns:
  properties: [compact-point-closures, countable-closed-point-separation, compact, sequential]
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.compactClosure
---
## Statement

Suppose $X$ has [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
If $f:A\to X$ is continuous and $A$ is [compact](../properties/compact.md)
and [sequential](../properties/sequential.md), then $\overline{f(A)}$ is compact.

## Proof

Let $q:X\to Q$ be the Kolmogorov quotient. It is continuous and closed,
and every open set of $X$ is pulled back from $Q$. Hence it suffices to
prove compactness of $\overline{q(f(A))}$.

The quotient has [compact point closures](kolmogorov-quotient-compact-point-closures.md),
so each point [specialises to a closed point](compact-point-closures-closed-specialisations.md).
For each $t\in A$ choose such a point $r(t)$ for $q(f(t))$. These
choices [vary continuously](closed-specialisations-countable-discrete.md),
so $K=r(A)$ is compact.

Take $x\in\overline{q(f(A))}$ and a closed specialisation $y$ of $x$.
If $y\notin K$, separate $y$ from each member of $K$ by disjoint open
sets. By compactness, finitely many of the neighbourhoods on the $K$
side cover $K$. Their union and the intersection of the corresponding
neighbourhoods of $y$ separate $K$ and $y$. The former contains every
$q(f(t))$ and the latter contains $x$, a contradiction.

Thus every point of the closure specialises to a member of $K$, and
$K$ lies in the closure. In any open cover of the closure a finite
subfamily covering $K$ therefore covers the whole closure. $\blacksquare$
