---
name: Pseudonormal R₀ spaces with a countable homeomorphism group are regular
kind: implication
hypotheses: [pseudonormal, r0, countable-homeomorphism-group]
conclusion: regular
status: lean
lean: TopologyByExample.PseudonormalSpace.regular_of_r0_countableHomeomorphisms
---
## Statement

A [pseudonormal](../properties/pseudonormal.md) [$R_0$](../properties/r0.md)
space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [regular](../properties/regular.md).

## Proof

Let $x$ be a point and $F$ a closed set missing it. By $R_0$ the
closure $C=\overline{\{x\}}$ consists of the points topologically
indistinguishable from $x$. In particular $C$ misses $F$. Each point
of $C$ can be exchanged with $x$ by a homeomorphism fixing every
other point. Hence $C$ is contained in the orbit of $x$.

Thus $C$ is countable. Pseudonormality separates $C$ and $F$ by
disjoint open sets, which also separate $x$ from $F$. $\blacksquare$
