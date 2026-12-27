---
name: "The Scott topology from a point-finite base"
kind: implication
hypotheses: [point-finite-base]
conclusion: scott
status: lean
lean: TopologyByExample.HasPointFiniteBase.scott
---
## Statement

Every space with a [point-finite base](../properties/point-finite-base.md)
has the [Scott topology](../properties/scott.md).

## Proof

The space is [Alexandrov](point-finite-base-implies-alexandrov.md),
so the open sets are the upper sets. A nonempty directed set with
a supremum has a [greatest element](point-finite-base-bounded-directed.md).
The two belong to the same upper sets, so every upper set is Scott-open. $\blacksquare$
