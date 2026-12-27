---
name: 'Locally countable refinements from a base'
kind: implication
hypotheses: [locally-countable-base]
conclusion: para-lindelof
status: lean
lean: TopologyByExample.HasLocallyCountableBase.paraLindelof
---
## Statement

Every space with a [locally countable base](../properties/locally-countable-base.md)
is [para-Lindelöf](../properties/para-lindelof.md).

## Proof

From the base keep those members contained in some member of the
given open cover. This is an open refinement covering the space.
The neighbourhoods witnessing local countability for the base also
work for the refinement. $\blacksquare$
