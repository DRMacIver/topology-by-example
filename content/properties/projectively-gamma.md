---
name: Projectively γ
aliases: [projective Gerlits–Nagy γ property]
role: secondary
counted: false
lean: (TopologyByExample.ProjectivelyGamma X)
lean_invariant: TopologyByExample.Projectively.invariant
forms:
  adjective: projectively γ
  predicate: is projectively γ
  negation: is not projectively γ
  plural: are projectively γ
  plural_negation: are not projectively γ
---
## Definition

A space $X$ is **projectively γ** if every continuous image of $X$ in a
[separable](separable.md) [metrizable](metrizable.md) space has
the [Gerlits–Nagy γ property](gamma-space.md).

## Motivation

The γ property is tested on open $\omega$-covers. If $X$ is completely
regular and every open $\omega$-cover has a countable $\omega$-subcover,
then [testing on these images suffices](../theorems/gamma-separable-metrizable-images.md)
to give the γ property of $X$. Without either hypothesis the image
condition still implies the [projective Rothberger property](../theorems/projectively-gamma-implies-projectively-rothberger.md)
and the [projective Hurewicz property](../theorems/projectively-gamma-implies-projectively-hurewicz.md).
