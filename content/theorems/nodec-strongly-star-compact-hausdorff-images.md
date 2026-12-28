---
name: Values on closed nonisolated points of strongly star-compact nodec spaces
kind: general
concerns: {properties: [nodec, strongly-star-compact, t2]}
status: lean
lean: TopologyByExample.NodecSpace.finite_image_closed
---
## Statement

Let $X$ be [strongly star-compact](../properties/strongly-star-compact.md)
and [nodec](../properties/nodec.md). Every continuous map from $X$
into a [Hausdorff](../properties/t2.md) space takes only finitely many
values on the closed nonisolated points of $X$.

## Proof

For such a map $f$ the range is
[strongly star-compact](point-star-continuous-images.md), hence
[countably compact](t2-strongly-star-compact-implies-countably-compact.md).
Suppose the set $E$ of values at closed nonisolated points were infinite.
It would have an accumulation point $p$ in the range.

Starting with $V_0=f(X)$, choose $y_n\in E\cap V_n$ distinct from $p$,
then disjoint open neighbourhoods $U_n$ of $y_n$ and $V_{n+1}$ of $p$
inside $V_n$. The $U_n$ are pairwise disjoint. Their inverse images
under $f$ each contain a closed nonisolated point, contradicting the
[disjoint open set obstruction](nodec-strongly-star-compact-disjoint-open-sets.md).
$\blacksquare$
