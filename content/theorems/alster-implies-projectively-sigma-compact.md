---
name: Alster spaces are projectively σ-compact
kind: implication
hypotheses: [alster]
conclusion: projectively-sigma-compact
status: lean
lean: TopologyByExample.Alster.projectivelySigmaCompact
---
## Statement

Every [Alster](../properties/alster.md) space is [projectively σ-compact](../properties/projectively-sigma-compact.md).

## Proof

A separable metrizable continuous image is [Alster](alster-countable-images.md)
and [of countable type](pseudometrizable-implies-countable-type.md).
Thus it is [σ-compact](alster-countable-type-implies-sigma-compact.md). $\blacksquare$
