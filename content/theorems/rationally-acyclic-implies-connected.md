---
name: Rationally acyclic spaces are connected
kind: implication
hypotheses:
- rationally-acyclic
conclusion: connected
status: lean
lean: TopologyByExample.CWComplexes.rationallyAcyclic_connected
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md) space is [connected](../properties/connected.md).

## Proof

A rationally acyclic space is path-connected by definition, hence connected. $\blacksquare$
