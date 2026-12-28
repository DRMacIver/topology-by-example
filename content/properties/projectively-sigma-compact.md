---
name: Projectively σ-compact
aliases: [projective σ-compactness]
role: secondary
counted: false
lean: (TopologyByExample.ProjectivelySigmaCompact X)
lean_invariant: TopologyByExample.Projectively.invariant
forms:
  adjective: projectively σ-compact
  predicate: is projectively σ-compact
  negation: is not projectively σ-compact
  plural: are projectively σ-compact
  plural_negation: are not projectively σ-compact
---
## Definition

A space $X$ is **projectively σ-compact** if every continuous image of $X$ in a
[separable](separable.md) [metrizable](metrizable.md) space is
[σ-compact](sigma-compact.md).

## Motivation

The image condition treats two familiar situations alike. A
[σ-compact domain](../theorems/sigma-compact-implies-projectively-sigma-compact.md)
has σ-compact images in every space. A
[pseudocompact domain](../theorems/pseudocompact-implies-projectively-sigma-compact.md)
has compact images in every metrizable space. The condition also follows
from a [winning strategy in the Menger game](../theorems/strategically-menger-implies-projectively-sigma-compact.md).
On [separable metrizable spaces](../theorems/projectively-sigma-compact-separable-metrizable-implies-sigma-compact.md)
it reduces to σ-compactness itself.
