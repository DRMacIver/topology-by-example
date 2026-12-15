---
name: Nontrivial connected GO-spaces have a cut point
kind: implication
hypotheses: [connected, ~subsingleton, go-space]
conclusion: has-cut-point
status: lean
lean: TopologyByExample.SatV1.hasCutPoint_of_generalizedOrdered
---
## Statement

A [connected](../properties/connected.md) [GO-space](../properties/go-space.md) with at least two points has a
[cut point](../properties/has-cut-point.md). In particular a connected space with at least three points and no cut
point is not a GO-space.

## Proof

Fix an order for which every point has a base of convex neighbourhoods. For any $b$ the ray $\{x<b\}$ is open: if
$x<b$, the open set $X\setminus\{b\}$ contains a convex neighbourhood of $x$, and this neighbourhood cannot contain a
point above $b$, since convexity would then put $b$ in it. Likewise $\{x>b\}$ is open. If $a<b$ had no point strictly
between them, the open rays $\{x<b\}$ and $\{x>a\}$ would be disjoint and cover $X$, and would be nonempty, contradicting
connectedness. So between any two distinct points lies a third. Choose $a<p<b$. The nonempty disjoint open rays
$\{x<p\}$ and $\{x>p\}$ cover $X\setminus\{p\}$, so $p$ is a cut point. $\blacksquare$
