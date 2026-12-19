---
name: Countable networks in R₀ spaces of countable extent with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [countable-extent, sigma-locally-finite-network, abelian-homeomorphism-group, finitely-many-orbits, r0]
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_abelian_r0
---
## Statement

Let $X$ be an [R₀](../properties/r0.md) space of
[countable extent](../properties/countable-extent.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has a [countable network](../properties/countable-network.md).

## Proof

Suppose $x,y$ are distinct and topologically indistinguishable.
Swapping them gives a homeomorphism. Conjugating this transposition
by a homeomorphism $h$ gives the transposition of $h(x)$ and $h(y)$.
Since the group is abelian, the two transpositions agree. Thus
$\{x,y\}$ is an entire orbit. There are only finitely many orbits,
so only finitely many points have an indistinguishable partner.

In an R₀ space each singleton closure is indiscrete, hence compact.
The [criterion for compact point closures](countable-extent-network-compact-point-closures.md)
gives the conclusion. $\blacksquare$
