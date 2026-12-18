---
name: Locally connected countable weakly locally compact semiregular T₁ spaces are discrete
kind: implication
hypotheses: [t1, semiregular, countable, weakly-locally-compact, locally-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.discrete_of_countable_semiregular_weaklyLocallyCompact_locallyConnected
---
## Statement

Every [countable](../properties/countable.md), [$T_1$](../properties/t1.md),
[semiregular](../properties/semiregular.md),
[weakly locally compact](../properties/weakly-locally-compact.md),
[locally connected](../properties/locally-connected.md) space is
[discrete](../properties/discrete.md).

## Proof

Each point has a connected open neighbourhood $V$. Since
[isolated points are dense](countable-t1-semiregular-weakly-locally-compact-dense-isolated.md),
$V$ contains an isolated point. Its singleton is open and also closed
by the $T_1$ property. Connectedness forces $V$ to equal that singleton.
$\blacksquare$
