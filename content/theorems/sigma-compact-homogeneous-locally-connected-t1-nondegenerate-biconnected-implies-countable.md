---
name: σ-compact homogeneous locally connected nondegenerate biconnected T₁ spaces are countable
kind: implication
hypotheses: [sigma-compact, homogeneous, locally-connected, nondegenerate, biconnected, t1]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_sigmaCompact_homogeneous_locallyConnected_biconnected
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md),
[homogeneous](../properties/homogeneous.md),
[locally connected](../properties/locally-connected.md),
[nondegenerate](../properties/nondegenerate.md),
[biconnected](../properties/biconnected.md) [T₁](../properties/t1.md) space
is [countable](../properties/countable.md).

## Proof

If such a space were uncountable, it would have
[two disjoint dense subsets](disjoint-dense-sigma-compact-homogeneous.md).
Each would have at least two points, since singletons are closed.
Since the space is
[hyperconnected](t1-locally-connected-biconnected-implies-hyperconnected.md),
each dense subset meets the intersection of any two nonempty open sets
and is therefore connected. This
[contradicts biconnectedness](disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
