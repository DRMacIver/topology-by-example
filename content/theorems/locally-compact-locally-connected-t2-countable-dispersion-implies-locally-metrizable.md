---
name: Local metrization from a countable dispersion set
kind: implication
hypotheses: [weakly-locally-compact, locally-connected, t2, has-countable-dispersion-set]
conclusion: locally-metrizable
status: lean
lean: TopologyByExample.DispersionNetwork.localMetric
---
## Statement

Every locally connected Hausdorff space with compact neighbourhoods
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [locally metrizable](../properties/locally-metrizable.md).

## Proof

Take the component of a point in a compact neighbourhood. It is compact
because components are closed, and it contains a connected open
neighbourhood of the point by local connectedness. Intersecting a
countable dispersion set with the component gives a countable dispersion
set there. The component is therefore
[second countable](locally-compact-sigma-compact-connected-t2-countable-dispersion-implies-second-countable.md)
and hence [metrizable](regular-t2-second-countable-implies-metrizable.md).
$\blacksquare$
