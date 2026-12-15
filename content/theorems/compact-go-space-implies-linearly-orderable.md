---
name: Compact GO-spaces are linearly orderable
kind: implication
hypotheses: [compact, go-space]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.LocalHomotopy.orderable_of_compact_go
---
## Statement

Every [compact](../properties/compact.md) [GO-space](../properties/go-space.md)
is [linearly orderable](../properties/linearly-orderable.md).

## Proof

Let $X$ be compact with a linear order giving a convex neighbourhood
base at each point. If $x<b$, choose a convex neighbourhood of $x$
that misses $b$, using the $T_1$ property. It lies wholly below $b$
by convexity. Thus the lower open rays are open, and the argument with
the order reversed gives the upper rays.

The identity map from $X$ to the same set with the order topology is
therefore continuous. A continuous bijection from a compact space to
a Hausdorff space is a homeomorphism, so the two topologies agree. $\blacksquare$
