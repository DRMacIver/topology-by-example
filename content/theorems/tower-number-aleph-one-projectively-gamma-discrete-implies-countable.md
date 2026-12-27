---
name: Projectively γ discrete spaces are countable when $\mathfrak t=\aleph_1$
kind: implication
hypotheses: [discrete, projectively-gamma]
conclusion: countable
axioms: [tower-number-aleph-one]
status: lean
lean: TopologyByExample.ProjectivelyGamma.countable_of_discrete
---
## Statement

Assume [$\mathfrak t=\aleph_1$](../axioms/tower-number-aleph-one.md).
Every [discrete](../properties/discrete.md) [projectively γ](../properties/projectively-gamma.md)
space is [countable](../properties/countable.md).

## Proof

Use [Rothberger’s equivalence](pseudo-intersection-and-tower-at-aleph-one.md)
to obtain the same bound for $\mathfrak p$. The
[discrete size criterion](projectively-gamma-discrete-threshold.md) gives
$|X|<\mathfrak p=\aleph_1$. $\blacksquare$
