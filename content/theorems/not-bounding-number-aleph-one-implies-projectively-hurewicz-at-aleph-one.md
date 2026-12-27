---
name: Spaces of size $\aleph_1$ are projectively Hurewicz when $\mathfrak b>\aleph_1$
kind: implication
hypotheses: [cardinality-aleph-one]
conclusion: projectively-hurewicz
axioms: ['~bounding-number-aleph-one']
status: lean
lean: TopologyByExample.ProjectivelyHurewicz.of_aleph_one
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
is [projectively Hurewicz](../properties/projectively-hurewicz.md).

## Proof

Apply the
[size criterion below the bounding number](projectively-hurewicz-below-threshold.md). $\blacksquare$
