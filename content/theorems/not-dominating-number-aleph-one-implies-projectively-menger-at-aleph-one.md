---
name: Spaces of size $\aleph_1$ are projectively Menger when $\mathfrak d>\aleph_1$
kind: implication
hypotheses: [cardinality-aleph-one]
conclusion: projectively-menger
axioms: ['~dominating-number-aleph-one']
status: lean
lean: TopologyByExample.ProjectivelyMenger.of_aleph_one
---
## Statement

Assume [$\mathfrak d>\aleph_1$](../axioms/dominating-number-aleph-one.md).
Every space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
is [projectively Menger](../properties/projectively-menger.md).

## Proof

Apply the
[size criterion below the dominating number](projectively-menger-below-threshold.md). $\blacksquare$
