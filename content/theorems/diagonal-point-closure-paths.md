---
name: Countable paracompactness from paths and diagonal neighbourhoods
kind: implication
hypotheses: [strongly-collectionwise-normal, lindelof, path-connected, ~ultraconnected]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.DiagonalPointClosures.countablyParacompact_of_paths
---
## Statement

Every [path connected](../properties/path-connected.md)
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
[Lindelöf](../properties/lindelof.md) space that is
[not ultraconnected](../properties/ultraconnected.md) is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Suppose otherwise and choose the [point closure $D$ and closed set $C$](diagonal-point-closure-obstruction.md).
Since $C$ contains the chosen point and is proper, there is a path from
$C$ to its complement. The inverse image of $C$ under the path is a
nonempty proper closed subset of the unit interval. By connectedness
it is not open, so there is a sequence outside this inverse image
converging to a point in it.

The images of the terms have closures disjoint from $D$. The image of
the limit lies in $C$ and hence has a neighbourhood missing every one
of these closures, contrary to continuity. $\blacksquare$
