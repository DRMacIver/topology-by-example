---
name: Countable networks in R₀ spaces of countable extent with a countable homeomorphism group
kind: implication
hypotheses: [countable-extent, sigma-locally-finite-network, countable-homeomorphism-group, r0]
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_group_r0
---
## Statement

Every [R₀](../properties/r0.md) space of
[countable extent](../properties/countable-extent.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has a [countable network](../properties/countable-network.md).

## Proof

Only finitely many points have a distinct indistinguishable partner.
Otherwise we could choose infinitely many disjoint pairs of such points,
either from one infinite class or from infinitely many classes.
Swapping any selection of these pairs preserves every open set, giving
uncountably many homeomorphisms.

By R₀, all points in the closure of a singleton are indistinguishable.
That closure is therefore indiscrete and compact. The
[criterion for compact point closures](countable-extent-network-compact-point-closures.md)
now gives a countable network. $\blacksquare$
