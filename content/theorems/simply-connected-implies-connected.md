---
name: Simply connected spaces are connected
kind: implication
hypotheses:
- simply-connected
conclusion: connected
status: lean
lean: TopologyByExample.CWComplexes.simplyConnected_connected
---
## Statement

Every [simply connected](../properties/simply-connected.md) space is [connected](../properties/connected.md).

## Proof

A simply connected space is path-connected by definition, and every path-connected space is connected. $\blacksquare$
