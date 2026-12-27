---
name: Projectively Hurewicz discrete spaces and the bounding number
kind: general
concerns: {properties: [projectively-hurewicz, discrete]}
status: lean
lean: TopologyByExample.ProjectivelyHurewicz.discrete_iff
---
## Statement

A [discrete](../properties/discrete.md) space $X$ is
[projectively Hurewicz](../properties/projectively-hurewicz.md) if and only if
$|X|<\mathfrak b$, where $\mathfrak b$ is the [bounding number](../axioms/bounding-number-aleph-one.md).

## Proof

The [size bound suffices for every space](projectively-hurewicz-below-threshold.md).

Choose an [unbounded family](bounding-dominating-splitting-numbers.md)
$F\subseteq\mathbb N^{\mathbb N}$ of size $\mathfrak b$.
If $F$ were Hurewicz, apply [indexed selection](hurewicz-indexed-selections.md)
to the covers $U_{n,k}=\{f\in F:f(n)\le k\}$ for $k\in\mathbb N$.
Let $g(n)$ bound the selected indices of cover $n$. Each $f\in F$
would then satisfy $f(n)\le g(n)$ for all sufficiently large $n$,
contradicting unboundedness.

Any discrete space of size at least $\mathfrak b$ maps continuously onto this
nonempty separable metrizable counterexample. It therefore fails to be projectively Hurewicz. $\blacksquare$
