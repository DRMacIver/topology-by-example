---
name: Local injective path connectedness in connected collectionwise Hausdorff countably metacompact meta-Lindelöf T₀ spaces
kind: implication
hypotheses: [t0, meta-lindelof, countably-metacompact, collectionwise-hausdorff, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paths_meta
---
## Statement

Every [connected](../properties/connected.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [$T_0$](../properties/t0.md) space
that is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every point [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Indeed, its closure is countably compact by countable metacompactness
and compact by the meta-Lindelöf property. The $T_0$ axiom then gives
a closed point in this closure.

Consequently any two points with disjoint closures have disjoint
open neighbourhoods, by separating their closed specialisations.
The [splicing argument](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
now applies to the closure of the diagonal, since every pair in it
has a common specialisation. $\blacksquare$
