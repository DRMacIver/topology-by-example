---
name: Dispersion-free biconnected scattered spaces are locally connected
kind: implication
hypotheses: [biconnected, ~has-dispersion-point, scattered]
conclusion: locally-connected
status: lean
lean: TopologyByExample.locallyConnectedSpace_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace
---
## Statement

Every [biconnected](../properties/biconnected.md), [scattered](../properties/scattered.md) space with no [dispersion point](../properties/has-dispersion-point.md) is [locally connected](../properties/locally-connected.md).

## Proof

Every biconnected, scattered space with no dispersion point is [finite](biconnected-not-dispersion-scattered-implies-finite.md). In any finite topological space, the intersection $U_x$ of all open neighbourhoods of a point $x$ is open, lies inside every neighbourhood of $x$, and is connected (any open subset of $U_x$ containing $x$ must equal $U_x$). Therefore the space is locally connected. $\blacksquare$
