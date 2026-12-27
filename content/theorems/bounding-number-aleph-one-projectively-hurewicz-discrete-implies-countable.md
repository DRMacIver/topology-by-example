---
name: Projectively Hurewicz discrete spaces are countable when $\mathfrak b=\aleph_1$
kind: implication
hypotheses: [discrete, projectively-hurewicz]
conclusion: countable
axioms: [bounding-number-aleph-one]
status: lean
lean: TopologyByExample.ProjectivelyHurewicz.countable_of_discrete
---
## Statement

Assume [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [discrete](../properties/discrete.md) [projectively Hurewicz](../properties/projectively-hurewicz.md)
space is [countable](../properties/countable.md).

## Proof

The
[discrete size criterion](projectively-hurewicz-discrete-threshold.md) gives
$|X|<\mathfrak b=\aleph_1$. $\blacksquare$
