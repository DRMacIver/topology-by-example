---
name: Under GCH, Lindelöf homogeneous locally connected nondegenerate biconnected T₁ spaces are separable
kind: implication
hypotheses: [lindelof, homogeneous, locally-connected, nondegenerate, biconnected, t1]
conclusion: separable
axioms: [gch]
status: lean
lean: TopologyByExample.separable_of_lindelof_homogeneous_locallyConnected_biconnected_gch
---
## Statement

Under the [generalized continuum hypothesis](../axioms/gch.md), every
[Lindelöf](../properties/lindelof.md), [homogeneous](../properties/homogeneous.md),
[locally connected](../properties/locally-connected.md),
[nondegenerate](../properties/nondegenerate.md),
[biconnected](../properties/biconnected.md) [T₁](../properties/t1.md) space
is [separable](../properties/separable.md).

## Proof

Such a space is
[countable](gch-lindelof-homogeneous-locally-connected-biconnected-implies-countable.md)
and hence [separable](countable-implies-separable.md). $\blacksquare$
