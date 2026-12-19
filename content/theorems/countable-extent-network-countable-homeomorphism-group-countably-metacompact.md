---
name: Countable networks in countably metacompact spaces of countable extent with a countable homeomorphism group
kind: implication
hypotheses: [countable-extent, sigma-locally-finite-network, countable-homeomorphism-group, countably-metacompact]
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_group_countablyMetacompact
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
space of [countable extent](../properties/countable-extent.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has a [countable network](../properties/countable-network.md).

## Proof

By the [disjoint pairs argument](countable-extent-network-countable-homeomorphism-group-r0.md),
countability of the homeomorphism group leaves only finitely many points
with a distinct indistinguishable partner. Countable metacompactness
and the network give
[compact point closures](countably-metacompact-network-compact-point-closures.md).
These conditions [give a countable network](countable-extent-network-compact-point-closures.md).
$\blacksquare$
