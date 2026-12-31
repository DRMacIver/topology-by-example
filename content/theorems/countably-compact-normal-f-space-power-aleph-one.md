---
name: Infinite countably compact normal Hausdorff F-spaces have size at least $2^{\aleph_1}$
kind: general
concerns:
  properties: [countably-compact, normal, t2, f-space, extremally-disconnected]
status: lean
lean: TopologyByExample.ExtremalTree.power_aleph_one_le
---
## Statement

Every infinite [countably compact](../properties/countably-compact.md)
[normal](../properties/normal.md) Hausdorff
[F-space](../properties/f-space.md) has cardinality at least
$2^{\aleph_1}$.

## Proof

A normal Hausdorff space is functionally Hausdorff, so applying the
[bound for normal subspaces](countably-compact-normal-subspaces-of-f-spaces.md)
to the whole space gives $|X|\ge 2^{\mathfrak p}$.

We have $\mathfrak p\ge\aleph_1$. Indeed, for any countable family
$(A_n)$ with the strong finite intersection property, choose distinct
points $a_n\in A_0\cap\cdots\cap A_n$. Then $\{a_n:n\in\mathbb N\}$
is an infinite pseudo-intersection. Hence $2^{\mathfrak p}\ge 2^{\aleph_1}$.

This includes the extremally disconnected case, since
[extremally disconnected spaces are F-spaces](extremally-disconnected-implies-f-space.md).
$\blacksquare$
