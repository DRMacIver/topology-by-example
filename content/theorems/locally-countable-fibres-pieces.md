---
name: Matching zero-dimensional covers of locally countably many fibres
kind: general
concerns: {properties: [locally-second-countable, regular-hausdorff, t1, zero-dimensional, countable-dimensional]}
status: lean
lean: TopologyByExample.ChartDimension.LocallyCountable.of_fibres
---
## Statement

Let $p:X\to J$ be continuous, with $X$
[regular Hausdorff](../properties/regular-hausdorff.md) and
[locally second countable](../properties/locally-second-countable.md)
and $J$ [$T_1$](../properties/t1.md).
Suppose every point has a neighbourhood meeting only countably many
fibres. If each fibre is covered by $n$
[zero-dimensional](../properties/zero-dimensional.md) subspaces
for the same finite $n$, so is $X$.

## Proof

First suppose each fibre is zero-dimensional. Given a point and an
open neighbourhood, choose a smaller closed neighbourhood inside
a second countable subspace meeting only countably many fibres.
It is a countable union of closed zero-dimensional subspaces, so is
[zero-dimensional](locally-second-countable-zero-dimensional-closed-sum.md).
Separate the point from the relative boundary by a relatively clopen
set. This set is closed in $X$ and open since it lies inside the
interior of the closed neighbourhood. Hence $X$ has a clopen basis.

In general label each fibre's pieces from $1$ to $n$. Take the
union of the pieces with the same label across all fibres.
The first argument applies to the restriction of $p$ to each
of these unions, so they give the required cover. $\blacksquare$
