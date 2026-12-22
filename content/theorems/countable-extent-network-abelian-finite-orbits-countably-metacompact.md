---
name: Countable networks in countably metacompact spaces of countable extent with an abelian homeomorphism group and finitely many orbits
kind: implication
hypotheses: [countable-extent, sigma-locally-finite-network, abelian-homeomorphism-group, finitely-many-orbits, countably-metacompact]
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_abelian_countablyMetacompact
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
space of [countable extent](../properties/countable-extent.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has a [countable network](../properties/countable-network.md).

## Proof

By the [transposition argument](countable-extent-network-abelian-finite-orbits-r0.md),
every pair of distinct indistinguishable points is an orbit. There are
only finitely many such pairs. Moreover, every singleton has
[compact closure](countably-metacompact-network-compact-point-closures.md)
by countable metacompactness and the network. Thus the
[criterion for compact point closures](countable-extent-network-compact-point-closures.md)
applies. $\blacksquare$
