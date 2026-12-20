---
name: Compact locally connected nondegenerate biconnected T₁ spaces are not homogeneous
kind: implication
hypotheses: [compact, locally-connected, nondegenerate, biconnected, t1]
conclusion: ~homogeneous
status: lean
lean: TopologyByExample.not_homogeneous_of_compact_locallyConnected_biconnected
---
## Statement

No [compact](../properties/compact.md),
[locally connected](../properties/locally-connected.md),
[nondegenerate](../properties/nondegenerate.md),
[biconnected](../properties/biconnected.md) [T₁](../properties/t1.md) space
is [homogeneous](../properties/homogeneous.md).

## Proof

Suppose such a space $X$ is homogeneous. Since $X$ is connected,
nondegenerate and T₁, it is infinite. By compactness and homogeneity
it has [two disjoint dense subsets](disjoint-dense-compact-homogeneous.md).
Both contain at least two points, since singletons are closed.
Moreover, $X$ is
[hyperconnected](t1-locally-connected-biconnected-implies-hyperconnected.md),
so each dense subset is connected, since it meets the intersection of any
two nonempty open sets. This
[contradicts biconnectedness](disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
