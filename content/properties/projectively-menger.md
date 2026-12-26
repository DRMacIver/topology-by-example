---
name: Projectively Menger
aliases: [projective Menger property]
role: secondary
counted: false
lean: (TopologyByExample.ProjectivelyMenger X)
lean_invariant: TopologyByExample.Projectively.invariant
forms:
  adjective: projectively Menger
  predicate: is projectively Menger
  negation: is not projectively Menger
  plural: are projectively Menger
  plural_negation: are not projectively Menger
---
## Definition

A space $X$ is **projectively Menger** if every continuous image of $X$ in a
[separable](separable.md) [metrizable](metrizable.md) space is
[Menger](menger.md).

## Motivation

Open covers of $X$ need not be obtained from covers of a single metrizable
image. For a completely regular Lindelöf space one can
[encode a sequence of covers](../theorems/projectively-menger-completely-regular-lindelof-implies-menger.md)
by countably many real functions, so the image condition gives the
Menger property. For a [countable power](../theorems/countable-power-projectively-menger.md),
the same image condition is equivalent to pseudocompactness of the power.
