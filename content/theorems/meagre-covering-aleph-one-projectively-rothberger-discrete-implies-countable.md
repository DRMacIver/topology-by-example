---
name: Projectively Rothberger discrete spaces are countable when $\operatorname{cov}(\mathcal M)=\aleph_1$
kind: implication
hypotheses: [discrete, projectively-rothberger]
conclusion: countable
axioms: [meagre-covering-aleph-one]
status: lean
lean: TopologyByExample.ProjectivelyRothberger.countable_of_discrete
---
## Statement

Assume [$\operatorname{cov}(\mathcal M)=\aleph_1$](../axioms/meagre-covering-aleph-one.md).
Every [discrete](../properties/discrete.md) [projectively Rothberger](../properties/projectively-rothberger.md)
space is [countable](../properties/countable.md).

## Proof

The
[discrete size criterion](projectively-rothberger-discrete-threshold.md) gives
$|X|<\operatorname{cov}(\mathcal M)=\aleph_1$. $\blacksquare$
