---
name: 'Completely normal locally compact spaces with local countable networks are first countable'
kind: implication
hypotheses: [completely-normal, locally-compact, locally-countable-network]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.NormalLimits.first_of_network
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[locally compact](../properties/locally-compact.md) space that
[locally has a countable network](../properties/locally-countable-network.md)
is [first countable](../properties/first-countable.md).

## Proof

The local networks give
[countable tightness](locally-countable-network-implies-countable-tightness.md),
so the [specialization chain criterion](completely-normal-specialization-chains.md)
applies. A neighbourhood with a countable network is hereditarily
Lindelöf, since the network restricts to every subspace and refines
every open cover there. Thus [separating incomparable
points](completely-normal-locally-lindelof-character.md) gives the
countable local bases. $\blacksquare$
