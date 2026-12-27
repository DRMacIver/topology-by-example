---
name: Discrete projectively σ-compact spaces are countable
kind: implication
hypotheses: [discrete, projectively-sigma-compact]
conclusion: countable
status: lean
lean: TopologyByExample.ProjectivelySigmaCompact.countable_of_discrete
---
## Statement

Every [discrete](../properties/discrete.md)
[projectively σ-compact](../properties/projectively-sigma-compact.md) space is
[countable](../properties/countable.md).

## Proof

The space is [projectively Hurewicz](projectively-sigma-compact-implies-projectively-hurewicz.md)
and hence [projectively Menger](projectively-hurewicz-implies-projectively-menger.md).
It is therefore [smaller than the continuum](projectively-menger-discrete-implies-cardinality-less-than-c.md)
and thus [functionally countable](projectively-sigma-compact-small-implies-functionally-countable.md).
A discrete space is metrizable, so this [forces countability](functionally-countable-submetrizable-implies-countable.md). $\blacksquare$
