---
name: 'Hausdorff strongly star-compact spaces are countably compact'
kind: implication
hypotheses: [t2, strongly-star-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.countablyCompact
---
## Statement

Every [Hausdorff](../properties/t2.md),
[strongly star-compact](../properties/strongly-star-compact.md) space
is [countably compact](../properties/countably-compact.md).

## Proof

Otherwise take a sequence with no cluster point. Its range $D$ is
infinite and every point has an open neighbourhood meeting $D$ in
only finitely many points. Removing from this neighbourhood the points
of $D$ other than the given point leaves an open neighbourhood by the
T₁ property, so $D$ is closed and discrete.

Choose disjoint finite blocks $D_n\subseteq D$ with
$|D_n|=n$ for $n\ge1$. Assign open neighbourhoods to their points
that are pairwise disjoint within each block. This is possible by
separating each pair in the block and intersecting the finitely many
neighbourhoods obtained at each point.

A [finite set must meet all the assigned neighbourhoods](point-star-neighbourhoods-of-closed-discrete-sets.md).
For each $n$ this set must contain at least $n$ points, a contradiction. $\blacksquare$
