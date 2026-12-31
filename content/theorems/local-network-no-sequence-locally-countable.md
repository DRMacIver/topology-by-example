---
name: Spaces with a countable network locally and no nontrivial convergent sequence are locally countable
kind: implication
hypotheses: [locally-countable-network, ~has-nontrivial-convergent-sequence]
conclusion: locally-countable
status: lean
lean: TopologyByExample.Independence.locally_countable
---
## Statement

A space with a [countable network locally](../properties/locally-countable-network.md)
and [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [locally countable](../properties/locally-countable.md).

## Proof

For each point take a neighbourhood with a countable network.
An injective sequence converging in the neighbourhood would still be
injective and convergent in the whole space. Thus the neighbourhood
is [countable](countable-network-no-sequence-countable.md). $\blacksquare$
