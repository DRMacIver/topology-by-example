---
name: Injective paths in coherent well-filtered subparacompact spaces
kind: implication
hypotheses: [coherent, well-filtered, k2-space, subparacompact, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnected_of_subpara_coherent_wellFiltered
---
## Statement

Let $X$ be [coherent](../properties/coherent.md),
[well-filtered](../properties/well-filtered.md),
[compactly generated](../properties/k2-space.md) and
[subparacompact](../properties/subparacompact.md).
If $X$ is [connected](../properties/connected.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
then it is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Relate two points when they have a common generalisation.
This symmetric relation includes every comparable pair, and related
points [have a common specialisation](subparacompact-common-specialisation.md)
by subparacompactness.

The [common generalisation criterion](common-generalisations-compact-tests.md)
gives a closed set of parameter pairs when applied to two paths
composed with the projections of the unit square. With one map
constant, the same criterion shows that every section of the
relation pulls back to a closed set along every continuous map
from a compact Hausdorff space. Compact generation therefore makes
the sections closed. The [splicing argument](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
now gives the result. $\blacksquare$
