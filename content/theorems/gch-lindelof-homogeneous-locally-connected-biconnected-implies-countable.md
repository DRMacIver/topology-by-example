---
name: Under GCH, Lindelöf homogeneous locally connected nondegenerate biconnected T₁ spaces are countable
kind: implication
hypotheses: [lindelof, homogeneous, locally-connected, nondegenerate, biconnected, t1]
conclusion: countable
axioms: [gch]
status: lean
lean: TopologyByExample.countable_of_lindelof_homogeneous_locallyConnected_biconnected_gch
---
## Statement

Under the [generalized continuum hypothesis](../axioms/gch.md), every
[Lindelöf](../properties/lindelof.md), [homogeneous](../properties/homogeneous.md),
[locally connected](../properties/locally-connected.md),
[nondegenerate](../properties/nondegenerate.md),
[biconnected](../properties/biconnected.md) [T₁](../properties/t1.md) space
is [countable](../properties/countable.md).

## Proof

If such a space were uncountable, it would have
[two disjoint dense subsets](gch-disjoint-dense-lindelof-homogeneous.md).
Each would have at least two points, since singletons are closed.
Since the space is
[hyperconnected](t1-locally-connected-biconnected-implies-hyperconnected.md),
each dense subset meets the intersection of any two nonempty open sets
and is therefore connected. This
[contradicts biconnectedness](disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
