---
name: Closed nonisolated points in strongly star-compact nodec spaces
kind: general
concerns: {properties: [nodec, strongly-star-compact]}
status: lean
lean: TopologyByExample.NodecSpace.no_disjoint_closed
---
## Statement

In a [strongly star-compact](../properties/strongly-star-compact.md)
[nodec](../properties/nodec.md) space there is no sequence of pairwise
disjoint open sets each containing a closed nonisolated point.

## Proof

Suppose $U_n$ were such sets, and choose a closed nonisolated point
$x_n\in U_n$ for each $n$. The set $D=\{x_n:n\in\mathbb N\}$ is
discrete, since $U_n$ isolates $x_n$ in $D$. It is therefore
[closed](nodec-discrete-closed-points.md).

Add $X\setminus D$ to the family to get an open cover. Since
$x_n$ belongs only to $U_n$, a set whose star is the whole space must
meet every $U_n$. No finite set can do so. $\blacksquare$
