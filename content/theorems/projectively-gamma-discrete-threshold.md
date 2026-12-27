---
name: Projectively γ discrete spaces and the pseudointersection number
kind: general
concerns: {properties: [projectively-gamma, discrete]}
status: lean
lean: TopologyByExample.ProjectivelyGamma.discrete_iff
---
## Statement

A [discrete](../properties/discrete.md) space $X$ is
[projectively γ](../properties/projectively-gamma.md) if and only if
$|X|<\mathfrak p$, where $\mathfrak p$ is the [pseudointersection number](../axioms/pseudo-intersection-number-continuum.md).

## Proof

The [size bound suffices for every space](projectively-gamma-below-threshold.md).

A [subspace of Cantor space of size at most $\mathfrak p$](cantor-subspace-not-gamma-at-p.md)
fails the γ property.

Any discrete space of size at least $\mathfrak p$ maps continuously onto this
nonempty separable metrizable counterexample. It therefore fails to be projectively γ. $\blacksquare$
