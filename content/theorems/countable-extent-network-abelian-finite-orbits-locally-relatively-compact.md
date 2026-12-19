---
name: Countable networks in locally relatively compact spaces of countable extent with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [countable-extent, sigma-locally-finite-network, abelian-homeomorphism-group, finitely-many-orbits, locally-relatively-compact]
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_abelian_local
---
## Statement

Let $X$ be a [locally relatively compact](../properties/locally-relatively-compact.md)
space of [countable extent](../properties/countable-extent.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has a [countable network](../properties/countable-network.md).

## Proof

The [transposition argument](countable-extent-network-abelian-finite-orbits-r0.md)
shows that every pair of distinct indistinguishable points is an orbit.
Only finitely many points belong to these pairs. Each singleton closure
is compact, being closed in a closed compact neighbourhood of its point.
The [criterion for compact point closures](countable-extent-network-compact-point-closures.md)
therefore gives a countable network. $\blacksquare$
