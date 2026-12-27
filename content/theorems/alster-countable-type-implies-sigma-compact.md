---
name: Alster spaces of countable type are σ-compact
kind: implication
hypotheses: [alster, countable-type]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.Alster.sigmaCompact_of_countableType
---
## Statement

Every [Alster](../properties/alster.md) space [of countable type](../properties/countable-type.md) is [σ-compact](../properties/sigma-compact.md).

## Proof

Countable type supplies [compact $G_\delta$ supersets](countable-type-compact-gdelta.md)
of compact sets. Apply the [compact $G_\delta$ test](alster-compact-gdelta-implies-sigma-compact.md). $\blacksquare$
