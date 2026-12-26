---
name: 'Splitting a countable base into discrete families'
kind: implication
hypotheses: [second-countable]
conclusion: sigma-discrete-base
status: lean
lean: TopologyByExample.SigmaDiscreteBase.of_secondCountable
---
## Statement

Every [second countable](../properties/second-countable.md) space has
a [σ-discrete base](../properties/sigma-discrete-base.md).

## Proof

Use the singleton subfamilies of a countable base. The whole
space meets at most one member of each family. $\blacksquare$
