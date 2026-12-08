---
name: Connected discrete spaces with an isolated point have a dispersion point
kind: implication
hypotheses:
- connected
- discrete
- has-isolated-point
conclusion: has-dispersion-point
status: lean
lean: TopologyByExample.PolishSpaces.connected_discrete_isolated_dispersionPoint
---
## Statement

Every [connected](../properties/connected.md), [discrete](../properties/discrete.md) space with an [isolated point](../properties/has-isolated-point.md) [has a dispersion point](../properties/has-dispersion-point.md).

## Proof

A connected discrete space with an isolated point is a singleton, whose unique point has an empty, hence totally disconnected, complement. $\blacksquare$
