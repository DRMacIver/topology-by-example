---
name: 'Compact sets in submaximal spaces'
kind: general
concerns:
  properties: [submaximal]
status: lean
lean: TopologyByExample.SubmaximalSpace.finite_nonisolated
---
## Statement

In a [submaximal](../properties/submaximal.md) space $X$, each compact set
contains only finitely many nonisolated points of $X$.

## Proof

Let $A$ be the set of nonisolated points of $X$ in a given compact set.
Each of its points is closed in $X$ by
[$T_{1/2}$](submaximal-implies-t-half.md), so $A$ is $T_1$.
If $A$ is infinite, the Ginsburg–Sands theorem gives an infinite discrete
or infinite cofinite subspace. For this dichotomy, suppose there is no
infinite cofinite subspace. Then in each infinite subspace one can find
a nonempty relatively open subset with infinite complement. Choose one
point there and continue in the complement. The chosen points form a
discrete set, since earlier points can be removed from a neighbourhood
by $T_1$ and later points were excluded by construction.

The cofinite alternative is impossible because such a subspace is
[resolvable](has-cofinite-topology-infinite-implies-resolvable.md),
whereas submaximality [passes to subspaces](subspace-submaximal.md)
and [precludes resolvability](resolvable-submaximal-implies-empty.md)
in a nonempty space. In the discrete case, the infinite discrete set is
[closed in $X$](nodec-td-discrete-closed.md), since submaximality gives
both $T_D$ and the nodec condition. A compact space cannot contain an
infinite closed discrete subspace. $\blacksquare$
