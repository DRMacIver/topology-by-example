---
name: Pseudonormal R₀ spaces with an abelian homeomorphism group are regular
kind: implication
hypotheses: [pseudonormal, r0, abelian-homeomorphism-group]
conclusion: regular
status: lean
lean: TopologyByExample.PseudonormalSpace.regular_of_r0_abelian
---
## Statement

A [pseudonormal](../properties/pseudonormal.md) [$R_0$](../properties/r0.md)
space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [regular](../properties/regular.md).

## Proof

Let $x$ be a point and $F$ a closed set missing it. By $R_0$ the
closure $C=\overline{\{x\}}$ consists of the points topologically
indistinguishable from $x$. In particular $C$ misses $F$. If $C$
contained three distinct points $a,b,c$, the transpositions of $a$
with $b$ and of $a$ with $c$ would be noncommuting homeomorphisms.

Thus $C$ is countable. Pseudonormality separates $C$ and $F$ by
disjoint open sets, which also separate $x$ from $F$. $\blacksquare$
