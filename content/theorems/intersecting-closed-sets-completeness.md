---
name: Completeness when uncountable closed sets meet
kind: general
concerns: {properties: [realcompact, dieudonne-complete, lindelof]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.complete
---
## Statement

Let $X$ be a [completely regular](../properties/completely-regular.md) [$T_1$](../properties/t1.md) space in which
any two uncountable closed sets intersect. [Realcompactness](../properties/realcompact.md),
[Dieudonné completeness](../properties/dieudonne-complete.md)
and [Lindelöfness](../properties/lindelof.md) are equivalent on $X$.

## Proof

A Lindelöf Tychonoff space is
[realcompact](completely-regular-t0-lindelof-implies-realcompact.md), and a
realcompact space is
[Dieudonné complete](realcompact-implies-dieudonne-complete.md).
Countable spaces are Lindelöf. For the remaining implication assume $X$
uncountable and fix a compatible complete uniformity. By
[small oscillation off a countable set](intersecting-closed-sets-uniformity.md)
applied to the identity, the cocountable filter is Cauchy. It
converges to some $x$. In any open cover a member containing $x$
therefore misses only countably many points. Covering these one
by one gives a countable subcover. $\blacksquare$
