---
name: 'Point-countable refinements from a base'
kind: implication
hypotheses: [point-countable-base]
conclusion: meta-lindelof
status: lean
lean: TopologyByExample.HasPointCountableBase.metaLindelof
---
## Statement

Every space with a [point-countable base](../properties/point-countable-base.md)
is [meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

The basic open sets lying inside members of a given open cover
form an open refinement covering the space. Each point still
belongs to only countably many of them. $\blacksquare$
