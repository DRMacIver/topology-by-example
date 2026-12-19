---
name: Countable homeomorphism groups of products of strongly 2-homogeneous Noetherian spaces
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~arg1.t1, ~arg1.connected, ~arg1.noetherian, ~arg1.strongly-2-homogeneous, ~arg2.t1, ~arg2.connected, ~arg2.noetherian, ~arg2.strongly-2-homogeneous, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.ClosedLines.countable
lean_proof: "fun _ _ _ _ _ _ _ _ _ _ ↦ TopologyByExample.HomeoGroups.ClosedLines.countable"
---
## Statement

Let $X$ and $Y$ be [connected](../properties/connected.md)
[T₁](../properties/t1.md) spaces that are
[Noetherian](../properties/noetherian.md) and
[strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).
Suppose both spaces are nonempty. If each has a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md),
then so does $X\times Y$.

## Proof

We may assume that both factors have at least two points, since a
singleton factor leaves the other unchanged. Call two points adjacent
if they share a coordinate, allowing a point to be adjacent to itself.
Every [homeomorphism preserves adjacency](product-noetherian-pairs.md).

Take a homeomorphism and two distinct points in one row $X\times\{b\}$.
If necessary interchange the target coordinates so that their images
again lie in one row. The whole row maps onto that row because it is
the set of common neighbours of the two points.

For each $x$ the points $(x,y)$ with $y\ne b$ must map outside this image
row, while remaining adjacent to the image of $(x,b)$. Thus the first
image coordinate depends only on $x$, and different $x$ give different
values. Consequently points in the same row must have equal second image
coordinates. The inverse satisfies the same conclusions, so restriction
to slices and projection give homeomorphisms of the corresponding factors.

There are only countably many choices of these two maps, even if the
factors are exchanged. Indeed, if there is any homeomorphism $X\to Y$,
all others are obtained by composing it with homeomorphisms of $X$.
$\blacksquare$
