---
name: Almost discrete spaces are scattered
kind: implication
hypotheses: [almost-discrete]
conclusion: scattered
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.scatteredSpace
cross_ids:
  pi-base: [T000573]
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is
[scattered](../properties/scattered.md).

## Proof

In an almost discrete space every point but one is isolated, so the space is
scattered by the theorem that
[a space in which every point but one is isolated is scattered](one-non-isolated-point-scattered.md).
$\blacksquare$
