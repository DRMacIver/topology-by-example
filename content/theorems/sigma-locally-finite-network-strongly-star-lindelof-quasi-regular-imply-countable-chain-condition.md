---
name: 'The chain condition for strongly star-Lindelöf quasi-regular spaces with a network'
kind: implication
hypotheses: [sigma-locally-finite-network, strongly-star-lindelof, quasi-regular]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.ccc_of_network_quasiRegular
---
## Statement

Every [strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
[quasi-regular](../properties/quasi-regular.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

For each nonempty open set $U$ choose a nonempty open set $V$ with
$\overline V\subseteq U$. For $x\in V$ we have
$\overline{\{x\}}\subseteq U$, so the
[star selection criterion](star-selections-sigma-locally-finite-network-chain-condition.md)
applies with a countable selection of points. $\blacksquare$
