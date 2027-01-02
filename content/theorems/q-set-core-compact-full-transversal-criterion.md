---
name: "The full transversal dichotomy in completely normal core-compact $\\sigma$-discrete Hausdorff spaces"
kind: general
concerns:
  properties: [core-compact, sigma-discrete, t2, completely-normal, full-transversal-dichotomy, alpha-1]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.ZFC.small_q_sets_iff_full_coreCompact
---
## Statement

The following conditions are equivalent.

* Every [$Q$-set](../axioms/uncountable-q-set.md) in Cantor space has
  cardinality less than the [bounding number](bounding-dominating-splitting-numbers.md)
  $\mathfrak b$.
* Every [completely normal](../properties/completely-normal.md)
  [core-compact](../properties/core-compact.md)
  [$\sigma$-discrete](../properties/sigma-discrete.md) Hausdorff space
  satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

*The bound gives the dichotomy.* Each space in the stated class
[has $\alpha_1$ under the bound](q-set-core-compact-alpha-1.md).
It therefore [has $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md)
and [satisfies the full dichotomy](alpha-1-5-implies-full-transversal-dichotomy.md).

*The dichotomy gives the bound.* Let $X$ be a completely normal
compact Hausdorff space of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md).
It is [weakly locally compact](compact-implies-weakly-locally-compact.md),
hence [regular](t2-weakly-locally-compact-implies-regular.md),
[locally compact](regular-weakly-locally-compact-implies-locally-compact.md)
and [core-compact](locally-compact-implies-core-compact.md).
Finite rank gives [weak $\sigma$-discreteness](finite-cantor-bendixson-rank-implies-weakly-sigma-discrete.md),
hence [$\sigma$-discreteness](weakly-sigma-discrete-implies-sigma-discrete.md).
Thus the hypothesis gives the dichotomy on $X$. The
[finite rank criterion](q-set-finite-rank-full-transversal-criterion.md)
now yields the $Q$-set bound. $\blacksquare$
