---
name: Compact KC spaces have closed retracts
kind: implication
hypotheses: [compact, kc-space]
conclusion: closed-retracts
status: lean
lean: TopologyByExample.compact_kc_closedRetracts
---
## Statement

Every [compact](../properties/compact.md) [KC](../properties/kc-space.md)
space has [closed retracts](../properties/closed-retracts.md).

## Proof

Every retract is a continuous image of the compact space, hence compact,
and therefore closed by the KC property. $\blacksquare$
