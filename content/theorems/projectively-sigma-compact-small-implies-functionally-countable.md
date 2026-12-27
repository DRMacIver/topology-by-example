---
name: Small projectively σ-compact spaces are functionally countable
kind: implication
hypotheses: [projectively-sigma-compact, cardinality-less-than-c]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.ProjectivelySigmaCompact.functionallyCountable_of_small
---
## Statement

A [projectively σ-compact](../properties/projectively-sigma-compact.md) space of
[size less than the continuum](../properties/cardinality-less-than-c.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

Every continuous real image is σ-compact, Hausdorff and smaller than the
continuum. It is therefore [functionally countable](sigma-compact-t2-small-implies-functionally-countable.md).
The inclusion of this image into the real line now shows that it is countable. $\blacksquare$
