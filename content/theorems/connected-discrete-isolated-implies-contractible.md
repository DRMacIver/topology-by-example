---
name: Connected discrete spaces with an isolated point are contractible
kind: implication
hypotheses:
- connected
- discrete
- has-isolated-point
conclusion: contractible
status: lean
lean: TopologyByExample.PolishSpaces.connected_discrete_isolated_contractible
---
## Statement

Every [connected](../properties/connected.md), [discrete](../properties/discrete.md) space with an [isolated point](../properties/has-isolated-point.md) is [contractible](../properties/contractible.md).

## Proof

A connected discrete space with an isolated point is a singleton, which is trivially contractible. $\blacksquare$
