---
name: 'The same $Q$-set bound decides universal $\alpha_1$ and $\alpha_2$ at finite rank'
kind: general
concerns:
  properties: [compact, t2, completely-normal, finite-cantor-bendixson-rank, alpha-1, alpha-2]
status: lean
lean: TopologyByExample.Alpha.small_q_sets_iff_one_at_finite_rank
---
## Statement

The following conditions are equivalent.

* Every [$Q$-set](../axioms/uncountable-q-set.md) in Cantor space has
  size strictly below the [bounding number](../axioms/bounding-number-aleph-one.md)
  $\mathfrak b$.
* Every [completely normal](../properties/completely-normal.md)
  compact Hausdorff space of
  [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
  has [$\alpha_1$](../properties/alpha-1.md).

## Proof

*The bound gives $\alpha_1$.*
Let $X$ belong to the stated class. Finite rank gives
[weak $\sigma$-discreteness](finite-cantor-bendixson-rank-implies-weakly-sigma-discrete.md),
hence [$\sigma$-discreteness](weakly-sigma-discrete-implies-sigma-discrete.md).
Fix a countable set $C\subseteq X$. Every open cover of $X$ has a
finite subfamily covering $C$ by compactness. Thus every point of
$\overline C$ is [the limit of a sequence from $C$](sigma-discrete-relative-closure.md).
Each discrete subspace of $\overline C$ therefore
[admits an injective coding by a $Q$-set](discrete-limits-q-set.md).
By hypothesis these discrete subspaces have size less than
$\mathfrak b$. The [small layer criterion](sigma-discrete-small-layers-alpha-1.md)
applies with $X$ itself as the relatively compact neighbourhood at
every point.

*Universal $\alpha_1$ gives the bound.*
An amalgamation almost containing every infinite set meets each of
them infinitely. Thus every space in the class has
[$\alpha_2$](../properties/alpha-2.md), which
[forces the same $Q$-set bound](q-set-finite-rank-alpha-2-criterion.md).
$\blacksquare$
