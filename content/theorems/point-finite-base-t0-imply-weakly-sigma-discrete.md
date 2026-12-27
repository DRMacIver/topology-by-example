---
name: "A point-finite base gives weak σ-discreteness in $T_0$ spaces"
kind: implication
hypotheses: [point-finite-base, t0]
conclusion: weakly-sigma-discrete
status: lean
lean: TopologyByExample.HasPointFiniteBase.weaklySigmaDiscrete
---
## Statement

Every [$T_0$](../properties/t0.md) space with a
[point-finite base](../properties/point-finite-base.md)
is [weakly σ-discrete](../properties/weakly-sigma-discrete.md).

## Proof

Let $r(x)$ count the basic open sets containing $x$. Their
finite intersection is the smallest neighbourhood of $x$, so
the space is Alexandrov. If $x\in\overline{\{y\}}$, every basic
open set containing $x$ also contains $y$. When $x\ne y$,
some basic open set distinguishes the two points, giving
$r(x)<r(y)$. Apply the
[rank criterion](alexandrov-specialization-rank-weakly-sigma-discrete.md). $\blacksquare$
