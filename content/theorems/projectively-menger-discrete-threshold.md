---
name: Projectively Menger discrete spaces and the dominating number
kind: general
concerns: {properties: [projectively-menger, discrete]}
status: lean
lean: TopologyByExample.ProjectivelyMenger.discrete_iff
---
## Statement

A [discrete](../properties/discrete.md) space $X$ is
[projectively Menger](../properties/projectively-menger.md) if and only if
$|X|<\mathfrak d$, where $\mathfrak d$ is the [dominating number](../axioms/dominating-number-aleph-one.md).

## Proof

The [size bound suffices for every space](projectively-menger-below-threshold.md).

Choose a [dominating family](bounding-dominating-splitting-numbers.md)
$D\subseteq\mathbb N^{\mathbb N}$ of size $\mathfrak d$.
It fails the Menger property. Indeed, for each positive integer $n$ use the
open cover by the sets
$$
U_{n,k}=\{f\in D:\forall i<n,\ f(i)\le k\},\qquad k\in\mathbb N.
$$
If $D$ were Menger, partition the positive integers into infinitely many
infinite sets and make Menger selections separately on each part. Let
$k_n$ bound the selected indices at stage $n$. Then for
every $f\in D$ we would have $f(n-1)\le k_n$ for infinitely many $n$,
contradicting domination of $i\mapsto k_{i+1}+1$.

Any discrete space of size at least $\mathfrak d$ maps continuously onto this
nonempty separable metrizable counterexample. It therefore fails to be projectively Menger. $\blacksquare$
