---
name: "The $Q$-set criterion for the full transversal dichotomy in completely normal compacta of finite rank"
kind: general
concerns:
  properties: [compact, t2, completely-normal, finite-cantor-bendixson-rank, full-transversal-dichotomy, alpha-1]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.ZFC.small_q_sets_iff_full_at_finite_rank
---
## Statement

The following conditions are equivalent.

* Every [$Q$-set](../axioms/uncountable-q-set.md) in Cantor space has
  cardinality less than the [bounding number](bounding-dominating-splitting-numbers.md)
  $\mathfrak b$.
* Every [completely normal](../properties/completely-normal.md)
  compact Hausdorff space of
  [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
  satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

*The bound gives the dichotomy.* Under the bound, every space in
this class [has $\alpha_1$](q-set-finite-rank-alpha-1-criterion.md).
This [implies $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md), which
[gives the full transversal dichotomy](alpha-1-5-implies-full-transversal-dichotomy.md).

*The dichotomy gives the bound.* Suppose some $Q$-set has cardinality
at least $\mathfrak b$. It gives a
[completely normal compact Hausdorff space failing the full dichotomy](q-set-full-transversal-compactum.md).
The third derivative of that space is empty, so it belongs to the
stated class. $\blacksquare$
