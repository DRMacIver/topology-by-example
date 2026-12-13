---
name: A σ-locally finite network in a countably compact space is countable
kind: implication
hypotheses:
- countably-compact
- sigma-locally-finite-network
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md) has a [countable network](../properties/countable-network.md).

## Proof

If a locally finite family had infinitely many nonempty members, choose a sequence of distinct such members and a point of each. Countable compactness gives a cluster point of the sequence. Each of its neighbourhoods meets infinitely many of the chosen members, contradicting local finiteness. Each locally finite family is thus finite, so a countable union of them is countable. $\blacksquare$
