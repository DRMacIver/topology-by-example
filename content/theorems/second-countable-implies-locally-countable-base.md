---
name: 'A countable base is locally countable'
kind: implication
hypotheses: [second-countable]
conclusion: locally-countable-base
status: lean
lean: TopologyByExample.HasLocallyCountableBase.of_secondCountable
---
## Statement

Every [second countable](../properties/second-countable.md) space has
a [locally countable base](../properties/locally-countable-base.md).

## Proof

For a countable base the whole space is a suitable neighbourhood
at every point. $\blacksquare$
