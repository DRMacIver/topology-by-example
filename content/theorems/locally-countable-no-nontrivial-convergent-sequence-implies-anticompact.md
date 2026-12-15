---
name: Locally countable spaces with no nontrivial convergent sequence are anticompact
kind: implication
hypotheses: [~has-nontrivial-convergent-sequence, locally-countable]
conclusion: anticompact
status: lean
lean: TopologyByExample.SatN.anticompactSpace_of_locallyCountableSpace
---
## Statement

Every [locally countable](../properties/locally-countable.md) space that does not [have a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is [anticompact](../properties/anticompact.md). No separation axiom is assumed.

## Proof

Every point has a countable open neighbourhood, so a compact subset $K$ is covered by finitely many countable open sets and is countable. A countable space is hereditarily Lindelöf. Hence every compact subspace of $X$ is hereditarily Lindelöf, and a space with no nontrivial convergent sequence all of whose compact subspaces are hereditarily Lindelöf is anticompact. $\blacksquare$
