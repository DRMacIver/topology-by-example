---
name: 'The two middle $\alpha$-gaps in completely normal compacta of finite rank'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, compact, t2, completely-normal, finite-cantor-bendixson-rank]
status: lean
lean: TopologyByExample.Alpha.finite_rank_middle_gaps_iff
---
## Statement

Suppose $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
where these are the [tower number](../axioms/tower-number-aleph-one.md),
[bounding number](../axioms/bounding-number-aleph-one.md) and
[dominating number](../axioms/dominating-number-aleph-one.md).
Among [completely normal](../properties/completely-normal.md)
compact Hausdorff spaces of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md),
the following are equivalent.

* Some space has [$\alpha_2$](../properties/alpha-2.md) and fails
  [$\alpha_{1.5}$](../properties/alpha-1-5.md).
* Some space has [$\alpha_3$](../properties/alpha-3.md) and fails
  $\alpha_2$.

## Proof

*From $\alpha_2$ without $\alpha_{1.5}$ to $\alpha_3$ without $\alpha_2$.*
A space failing $\alpha_{1.5}$ also
[fails $\alpha_1$](alpha-1-implies-alpha-1-5.md). By the
[criterion for universal $\alpha_1$](q-set-finite-rank-alpha-1-criterion.md)
there must be a [$Q$-set](../axioms/uncountable-q-set.md) of size at
least $\mathfrak b$ in Cantor space. Such a set gives a
[compactum with $\alpha_3$ but not $\alpha_2$](q-set-finite-rank-alpha-3-not-alpha-2.md)
with empty third derivative. This direction uses no cardinal hypothesis.

*From $\alpha_3$ without $\alpha_2$ to $\alpha_2$ without $\alpha_{1.5}$.*
Failure of $\alpha_2$ gives a $Q$-set of size at least $\mathfrak b$
by the [criterion for universal $\alpha_2$](q-set-finite-rank-alpha-2-criterion.md).
Under either cardinal hypothesis the
[interval construction on binary branches](q-set-middle-alpha-gaps.md)
applies. Taking $r(k)=k$ leaves only the upper endpoint over each
prefix. This gives a completely normal compact Hausdorff space with
empty third derivative, with $\alpha_2$ and without $\alpha_{1.5}$.
$\blacksquare$
