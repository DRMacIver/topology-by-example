---
name: Countable dense homogeneity of products of strongly 2-homogeneous Noetherian spaces
kind: transfer
operator: product
clauses:
  - [~arg1.t1, ~arg1.connected, ~arg1.noetherian, ~arg1.strongly-2-homogeneous, ~arg2.t1, ~arg2.connected, ~arg2.noetherian, ~arg2.strongly-2-homogeneous, ~arg1.separable, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.subsingleton, arg2.subsingleton]
status: lean
lean: TopologyByExample.HomeoGroups.ClosedLines.cdh
lean_proof: "fun _ _ _ _ _ _ _ _ _ _ h ↦ TopologyByExample.HomeoGroups.ClosedLines.cdh h"
---
## Statement

Let $X$ and $Y$ be [connected](../properties/connected.md)
[T₁](../properties/t1.md) spaces that are
[Noetherian](../properties/noetherian.md) and
[strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).
If both factors are [separable](../properties/separable.md) and
$X\times Y$ is [countable dense homogeneous](../properties/countable-dense-homogeneous.md),
then at least one factor has at most one point.

## Proof

Suppose both factors have at least two points. Neither has an isolated
point, by connectedness. Choose $a\in X$ and $b\in Y$ and take countable
dense sets $A$ in $X$ and $B$ in $Y$ omitting $a$ and $b$ respectively.
Such sets exist since deleting a point from a dense set leaves it dense
in a T₁ space without isolated points.

In $A\times B$ each point shares a coordinate with some other point.
In $(A\times B)\cup\{(a,b)\}$ the added point has no such neighbour.
[Sharing a coordinate is invariant](product-noetherian-pairs.md), so no
homeomorphism can carry the first countable dense set to the second.
$\blacksquare$
