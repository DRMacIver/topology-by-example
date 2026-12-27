---
name: 'Second countable neighbourhoods from a locally countable base'
kind: implication
hypotheses: [locally-countable-base]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.HasLocallyCountableBase.locallySecondCountable
---
## Statement

Every space with a [locally countable base](../properties/locally-countable-base.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

For each point choose a neighbourhood meeting only countably many
members of the base. Their traces form a countable base of the
neighbourhood in its subspace topology. $\blacksquare$
