---
name: 'One point tests both transversal dichotomies in a homogeneous space'
kind: general
concerns:
  properties: [homogeneous, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.transversalAt_iff_of_homogeneous
---
## Statement

Fix $x$ in a [homogeneous](../properties/homogeneous.md) space $X$.
The [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at $x$ if and only if it holds throughout $X$. The same holds
for the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

*From $x$ to every point.* Given $y\in X$ choose a homeomorphism
$f:X\to X$ taking $y$ to $x$. The
[subspace test at one point](transversal-subspace-at.md) applies
since $f[X]=X$. Each dichotomy at $x=f(y)$ therefore gives the same
dichotomy at $y$.

*From the space to $x$.* Both properties of the space require their
respective conditions at every point. $\blacksquare$
