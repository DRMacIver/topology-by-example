---
name: Acyclic spaces are connected
kind: implication
hypotheses:
- acyclic
conclusion: connected
status: lean
lean: TopologyByExample.CWComplexes.acyclic_connected
---
## Statement

Every [acyclic](../properties/acyclic.md) space is [connected](../properties/connected.md).

## Proof

An acyclic space is path-connected by definition, hence connected. $\blacksquare$
