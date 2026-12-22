---
name: Countable networks in locally relatively compact spaces of countable extent with a countable homeomorphism group
kind: implication
hypotheses: [countable-extent, sigma-locally-finite-network, countable-homeomorphism-group, locally-relatively-compact]
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_group_local
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
space of [countable extent](../properties/countable-extent.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
and a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has a [countable network](../properties/countable-network.md).

## Proof

By the [disjoint pairs argument](countable-extent-network-countable-homeomorphism-group-r0.md),
countability of the homeomorphism group leaves only finitely many points
with a distinct indistinguishable partner. For each $x$ choose a closed
compact neighbourhood $K$. Then $\overline{\{x\}}$ is a closed subset
of $K$, hence compact. The
[criterion for compact point closures](countable-extent-network-compact-point-closures.md)
applies. $\blacksquare$
