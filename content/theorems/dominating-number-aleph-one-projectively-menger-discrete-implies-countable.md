---
name: Projectively Menger discrete spaces are countable when $\mathfrak d=\aleph_1$
kind: implication
hypotheses: [discrete, projectively-menger]
conclusion: countable
axioms: [dominating-number-aleph-one]
status: lean
lean: TopologyByExample.ProjectivelyMenger.countable_of_discrete
---
## Statement

Assume [$\mathfrak d=\aleph_1$](../axioms/dominating-number-aleph-one.md).
Every [discrete](../properties/discrete.md) [projectively Menger](../properties/projectively-menger.md)
space is [countable](../properties/countable.md).

## Proof

The
[discrete size criterion](projectively-menger-discrete-threshold.md) gives
$|X|<\mathfrak d=\aleph_1$. $\blacksquare$
