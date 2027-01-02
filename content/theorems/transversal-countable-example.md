---
name: "A countable Hausdorff space separating the transversal dichotomies"
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, finite-cantor-bendixson-rank, strongly-frechet-urysohn, countable-strong-fan-tightness, alpha-3, alpha-2, partial-transversal-dichotomy, full-transversal-dichotomy]
  spaces: [tagged-level-space]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.ZFC.exists_countable
---
## Statement

There exists a countably infinite Hausdorff space $X$ with the
following properties.

* $X$ is [almost discrete](../properties/almost-discrete.md) and has
  [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md).
* It is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md),
  has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  and satisfies [$\alpha_3$](../properties/alpha-3.md) and the
  [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).
* It fails both [$\alpha_2$](../properties/alpha-2.md) and the
  [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
  Both fail at the unique nonisolated point.

## Proof

The [tagged level space](../spaces/tagged-level-space/index.md)
is [countably infinite](../spaces/tagged-level-space/countably-infinite.md)
and [Hausdorff](../spaces/tagged-level-space/t2.md). Its
[only nonisolated point is $0$](../spaces/tagged-level-space/almost-discrete.md),
so the [second derivative is empty](../spaces/tagged-level-space/finite-cantor-bendixson-rank.md).
It has [strong Fréchet selection and countable strong fan tightness](../spaces/tagged-level-space/strongly-frechet-urysohn.md)
and [satisfies $\alpha_3$ and the partial dichotomy](../spaces/tagged-level-space/alpha-3.md).

At $0$ the levels on the first tag
[violate the full dichotomy](../spaces/tagged-level-space/full-transversal-dichotomy.md).
The columns on the second tag
[violate $\alpha_2$](../spaces/tagged-level-space/alpha-2.md)
at the same point. $\blacksquare$
