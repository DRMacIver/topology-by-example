---
name: Compact spaces are quasi-H-closed
kind: implication
hypotheses: [compact]
conclusion: quasi-h-closed
status: lean
lean: TopologyByExample.QuasiHClosedSpace.of_compact
---
## Statement

Every [compact](../properties/compact.md) space is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Given an open cover, take a finite subcover. The closures of its members still cover the space. $\blacksquare$
