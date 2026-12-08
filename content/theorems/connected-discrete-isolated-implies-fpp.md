---
name: Connected discrete spaces with an isolated point have the fixed-point property
kind: implication
hypotheses:
- connected
- discrete
- has-isolated-point
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.PolishSpaces.connected_discrete_isolated_fpp
---
## Statement

Every [connected](../properties/connected.md), [discrete](../properties/discrete.md) space with an [isolated point](../properties/has-isolated-point.md) has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

A connected discrete space with an isolated point is a singleton, so its unique point is fixed by every map. $\blacksquare$
