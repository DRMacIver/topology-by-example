---
name: Spaces of size $\aleph_1$ are projectively γ when $\mathfrak t>\aleph_1$
kind: implication
hypotheses: [cardinality-aleph-one]
conclusion: projectively-gamma
axioms: ['~tower-number-aleph-one']
status: lean
lean: TopologyByExample.ProjectivelyGamma.of_aleph_one
---
## Statement

Assume [$\mathfrak t>\aleph_1$](../axioms/tower-number-aleph-one.md).
Every space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
is [projectively γ](../properties/projectively-gamma.md).

## Proof

Use [Rothberger’s equivalence](pseudo-intersection-and-tower-at-aleph-one.md)
to obtain the same bound for $\mathfrak p$. Apply the
[size criterion below the pseudointersection number](projectively-gamma-below-threshold.md). $\blacksquare$
