---
name: Essential loops near the original points of a two-point extension
kind: transfer
operator: two-open-points
clauses:
  - [~arg1.countable, ~arg1.t1, arg1.discrete, ~result.semilocally-simply-connected]
status: lean
lean: TopologyByExample.TwoOpenPoints.not_semiSimple_of_countable
lean_proof: >-
  fun hc ht hs => Classical.byContradiction fun h =>
    @TopologyByExample.TwoOpenPoints.not_semiSimple_of_countable X _ ht hc h hs
---
## Statement

If $X$ is [countable](../properties/countable.md),
[$T_1$](../properties/t1.md) and [nondiscrete](../properties/discrete.md),
its [extension by two isolated points](../operators/two-open-points.md)
is not [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Take a nonisolated point $x$ of $X$. Every neighbourhood of $x$ in
the extension contains both added points and some $y\in X$ distinct
from $x$. These four points form a
[pseudocircle](../spaces/pseudocircle/index.md) $P$.
Choose a loop in $P$ based at $x$ that is not nullhomotopic in $P$,
using the [fundamental group of $P$](../spaces/pseudocircle/results/fundamental-group.md).

A based nullhomotopy of this loop in the whole extension would be a
map from the compact Hausdorff unit square whose boundary values lie
in $P$. By the [compact Hausdorff test](two-open-points-compact-tests.md)
there would then be a map to $P$ with the same boundary values. This
would contract the loop in $P$, a contradiction. $\blacksquare$
