---
name: Path-connected spaces with dispersion points and no local path connectedness are ultraconnected
kind: implication
hypotheses: [path-connected, has-dispersion-point, ~locally-path-connected]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_locallyPathConnected
---
## Statement

A [path-connected](../properties/path-connected.md) space that is not
[locally path connected](../properties/locally-path-connected.md) but has a
[dispersion point](../properties/has-dispersion-point.md) is
[ultraconnected](../properties/ultraconnected.md).

## Proof

The [dichotomy](path-connected-dispersion-point-dichotomy.md) leaves either a dense
singleton, which gives [local path connectedness](dense-point-locally-path-connected.md),
or a point lying in every singleton closure. The latter makes every two singleton
closures intersect. $\blacksquare$
