---
name: Pseudonormal R₀ spaces with a countable dispersion set are regular
kind: implication
hypotheses: [pseudonormal, r0, has-countable-dispersion-set]
conclusion: regular
status: lean
lean: TopologyByExample.PseudonormalSpace.regular_of_r0_countableDispersion
---
## Statement

A [pseudonormal](../properties/pseudonormal.md) [$R_0$](../properties/r0.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [regular](../properties/regular.md).

## Proof

Let $x$ be a point and $F$ a closed set missing it. By $R_0$ the
closure $C=\overline{\{x\}}$ consists of the points topologically
indistinguishable from $x$. In particular $C$ misses $F$. Let $D$ be a
countable dispersion set. At most one point of $C$ lies outside $D$,
since any two would form a connected two-point subspace of the totally
disconnected complement.

Thus $C$ is countable. Pseudonormality separates $C$ and $F$ by
disjoint open sets, which also separate $x$ from $F$. $\blacksquare$
