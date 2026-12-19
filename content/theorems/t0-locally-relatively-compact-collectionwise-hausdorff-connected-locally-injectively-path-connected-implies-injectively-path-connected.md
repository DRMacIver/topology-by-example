---
name: Local injective path connectedness in connected collectionwise Hausdorff locally relatively compact T₀ spaces
kind: implication
hypotheses: [t0, locally-relatively-compact, collectionwise-hausdorff, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paths_local
---
## Statement

Every [connected](../properties/connected.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[locally relatively compact](../properties/locally-relatively-compact.md)
[$T_0$](../properties/t0.md) space
that is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every point $x$ has a closed point in $\overline{\{x\}}$. Indeed,
this closure is closed in a compact neighbourhood closure, hence compact.
A minimal nonempty closed subset exists by compactness and Zorn's
lemma. Every point in it has that set as its closure, so it is a
singleton by $T_0$.

Consequently any two points with disjoint closures have disjoint
open neighbourhoods, by separating their closed specialisations.
The [splicing argument](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
now applies to the closure of the diagonal, since every pair in it
has a common specialisation. $\blacksquare$
