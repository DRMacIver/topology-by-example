---
name: Local injective path connectedness in connected collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paths_dSpace
---
## Statement

Every [connected](../properties/connected.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
that is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every point $x$ has a closed point in $C=\overline{\{x\}}$.
Assign $X$ to the points of $C$ and $X\setminus C$ to the others.
A closed discrete set whose assigned neighbourhoods cover $X$ meets
$C$, and each of its points is closed in $X$.

Consequently any two points with disjoint closures have disjoint
open neighbourhoods, by separating their closed specialisations.
The [splicing argument](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
now applies to the closure of the diagonal, since every pair in it
has a common specialisation. $\blacksquare$
