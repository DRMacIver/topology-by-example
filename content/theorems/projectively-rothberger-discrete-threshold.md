---
name: Projectively Rothberger discrete spaces and the covering number of the meagre ideal
kind: general
concerns: {properties: [projectively-rothberger, discrete]}
status: lean
lean: TopologyByExample.ProjectivelyRothberger.discrete_iff
---
## Statement

A [discrete](../properties/discrete.md) space $X$ is
[projectively Rothberger](../properties/projectively-rothberger.md) if and only if
$|X|<\operatorname{cov}(\mathcal M)$, where $\operatorname{cov}(\mathcal M)$ is the [covering number of the meagre ideal](../axioms/meagre-covering-aleph-one.md).

## Proof

The [size bound suffices for every space](projectively-rothberger-below-threshold.md).

There is a [non-Rothberger subspace of Baire space](meagre-covering-non-rothberger.md)
of size $\operatorname{cov}(\mathcal M)$. Indeed take a family of
functions with no common match. A Rothberger selection from the covers
testing one coordinate at a time would give a common match.

Any discrete space of size at least $\operatorname{cov}(\mathcal M)$ maps continuously onto this
nonempty separable metrizable counterexample. It therefore fails to be projectively Rothberger. $\blacksquare$
