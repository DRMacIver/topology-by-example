---
name: Connected discrete spaces with an isolated point admit a topological group structure
kind: implication
hypotheses:
- connected
- discrete
- has-isolated-point
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.connected_discrete_isolated_group
---
## Statement

Every [connected](../properties/connected.md), [discrete](../properties/discrete.md) space with an [isolated point](../properties/has-isolated-point.md) [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

A connected discrete space with an isolated point is a singleton and carries the trivial topological group structure. $\blacksquare$
