---
name: In the absence of measurable cardinals no locally connected nondegenerate biconnected T₁ space is Baire
kind: implication
hypotheses: [t1, nondegenerate, biconnected, locally-connected]
conclusion: ~baire
axioms: [no-measurable-cardinals]
status: lean
lean: TopologyByExample.not_baireSpace_of_belowMeasurable_locallyConnected_biconnected
lean_proof: >-
  by
    have : TopologyByExample.BelowMeasurable X := a1 X
    exact TopologyByExample.not_baireSpace_of_belowMeasurable_locallyConnected_biconnected
---
## Statement

Assume [there are no measurable cardinals](../axioms/no-measurable-cardinals.md).
No [nondegenerate](../properties/nondegenerate.md),
[locally connected](../properties/locally-connected.md),
[biconnected](../properties/biconnected.md) [$T_1$](../properties/t1.md)
space is [Baire](../properties/baire.md).

## Proof

The underlying set has cardinality below every measurable cardinal.
Thus the [ultrafilter obstruction](below-measurable-locally-connected-t1-nondegenerate-biconnected-implies-not-baire.md)
applies. $\blacksquare$
