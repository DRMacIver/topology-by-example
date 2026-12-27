---
name: Spaces smaller than the continuum are projectively γ when $\mathfrak p=\mathfrak c$
kind: implication
hypotheses: [cardinality-less-than-c]
conclusion: projectively-gamma
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.ProjectivelyGamma.of_small_of_p_eq_c
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Every space of [size smaller than the continuum](../properties/cardinality-less-than-c.md)
is [projectively γ](../properties/projectively-gamma.md).

## Proof

The hypothesis gives $|X|<\mathfrak p$.
Apply the [size bound for the projective γ property](projectively-gamma-below-threshold.md). $\blacksquare$
