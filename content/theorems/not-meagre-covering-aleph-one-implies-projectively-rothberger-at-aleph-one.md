---
name: Spaces of size $\aleph_1$ are projectively Rothberger when $\operatorname{cov}(\mathcal M)>\aleph_1$
kind: implication
hypotheses: [cardinality-aleph-one]
conclusion: projectively-rothberger
axioms: ['~meagre-covering-aleph-one']
status: lean
lean: TopologyByExample.ProjectivelyRothberger.of_aleph_one
---
## Statement

Assume [$\operatorname{cov}(\mathcal M)>\aleph_1$](../axioms/meagre-covering-aleph-one.md).
Every space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
is [projectively Rothberger](../properties/projectively-rothberger.md).

## Proof

Apply the
[size criterion below the covering number of the meagre ideal](projectively-rothberger-below-threshold.md). $\blacksquare$
