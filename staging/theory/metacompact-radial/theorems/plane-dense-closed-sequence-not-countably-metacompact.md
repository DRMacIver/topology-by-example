---
name: Dense closed sequences obstruct countable metacompactness in plane topologies
kind: general
status: lean
lean: TopologyByExample.not_countablyMetacompactSpace_of_plane_dense_closed_sets
concerns:
  properties: [countably-metacompact]
---
## Statement

Let $e:\mathbb R^2\to X$ be continuous on every horizontal and vertical
line. Suppose $F_n$ is a decreasing sequence of closed subsets of $X$
with empty intersection, and each $e^{-1}(F_n)$ is dense in the Euclidean
plane. Then $X$ is not countably metacompact.

## Proof

Countable metacompactness would give open sets $G_n\supseteq F_n$ with
empty intersection. Their complements form a countable closed cover.
By [the rectangle theorem](coordinate-lines-closed-cover-rectangle.md),
some $e^{-1}(X\setminus G_n)$ contains a nonempty open rectangle. This
rectangle must meet the dense set $e^{-1}(F_n)$, contradicting
$F_n\subseteq G_n$. $\blacksquare$
