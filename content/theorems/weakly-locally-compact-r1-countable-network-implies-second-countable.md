---
name: Weakly locally compact R₁ spaces with a countable network are second countable
kind: implication
hypotheses: [weakly-locally-compact, r1, countable-network]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountable_of_weaklyLocallyCompact_r1_network
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[R₁](../properties/r1.md) space with a
[countable network](../properties/countable-network.md) is
[second countable](../properties/second-countable.md).

## Proof

Each point has a compact neighbourhood $K$. It is R₁, and the traces
on $K$ of the network members give a countable network. Thus $K$ is
[pseudometrizable](compact-countable-network-r1-implies-pseudometrizable.md)
and [second countable](pseudometrizable-weakly-lindelof-implies-second-countable.md),
since compact spaces are weakly Lindelöf.

The interiors of these compact neighbourhoods form an open cover. The
space is [Lindelöf](countable-network-implies-hereditarily-lindelof.md),
so choose a countable subcover. Each selected interior has a countable
base consisting of sets open in the whole space. The union of those
bases is a countable base for the space. $\blacksquare$
