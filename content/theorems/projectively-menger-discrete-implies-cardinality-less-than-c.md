---
name: Discrete projectively Menger spaces are smaller than the continuum
kind: implication
hypotheses: [discrete, projectively-menger]
conclusion: cardinality-less-than-c
status: lean
lean: TopologyByExample.ProjectivelyMenger.small_discrete
---
## Statement

Every [discrete](../properties/discrete.md)
[projectively Menger](../properties/projectively-menger.md) space has
[cardinality less than the continuum](../properties/cardinality-less-than-c.md).

## Proof

The [discrete size criterion](projectively-menger-discrete-threshold.md)
gives $|X|<\mathfrak d$, and the
[dominating number](bounding-dominating-splitting-numbers.md)
is at most the continuum. $\blacksquare$
