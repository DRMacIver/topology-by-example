---
name: Scattered T₁ spaces are quasi-regular
kind: implication
hypotheses: [t1, scattered]
conclusion: quasi-regular
status: lean
lean: TopologyByExample.QuasiRegularSpace.of_scattered
---
## Statement

Every [scattered](../properties/scattered.md) [T₁](../properties/t1.md) space is
[quasi-regular](../properties/quasi-regular.md).

## Proof

Inside a nonempty open set, choose a point isolated in that set.
Its singleton is open in the whole space since the chosen set was open.
It is closed by the T₁ axiom and therefore equals its closure. $\blacksquare$
