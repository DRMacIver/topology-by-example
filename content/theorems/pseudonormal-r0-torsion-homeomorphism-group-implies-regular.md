---
name: Pseudonormal R₀ spaces with a torsion homeomorphism group are regular
kind: implication
hypotheses: [pseudonormal, r0, torsion-homeomorphism-group]
conclusion: regular
status: lean
lean: TopologyByExample.PseudonormalSpace.regular_of_r0_torsion
---
## Statement

A [pseudonormal](../properties/pseudonormal.md) [$R_0$](../properties/r0.md)
space with a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [regular](../properties/regular.md).

## Proof

Let $x$ be a point and $F$ a closed set missing it. By $R_0$ the
closure $C=\overline{\{x\}}$ consists of the points topologically
indistinguishable from $x$. In particular $C$ misses $F$. If $C$
were infinite, choose distinct points $x_n$ in $C$ indexed by the
integers. Sending each $x_n$ to $x_{n+1}$ and fixing all other points
would preserve every open set, giving a homeomorphism of infinite order.

Thus $C$ is countable. Pseudonormality separates $C$ and $F$ by
disjoint open sets, which also separate $x$ from $F$. $\blacksquare$
