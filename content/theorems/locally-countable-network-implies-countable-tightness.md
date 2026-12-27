---
name: "Local countable networks give countable tightness"
kind: implication
hypotheses: [locally-countable-network]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.Cardinals.tightness_of_locallyCountableNetwork
---
## Statement

A space which [locally has a countable network](../properties/locally-countable-network.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Since [tightness is local](tightness-is-local.md), it suffices to work
in a space with a countable network. Given a subset $A$, choose one
point of $A$ in each network member meeting it. The chosen points meet
every open set meeting $A$, so their closure contains $A$ and therefore
also $\overline A$. $\blacksquare$
