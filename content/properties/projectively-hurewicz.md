---
name: Projectively Hurewicz
aliases: [projective Hurewicz property]
role: secondary
counted: false
lean: (TopologyByExample.ProjectivelyHurewicz X)
lean_invariant: TopologyByExample.Projectively.invariant
forms:
  adjective: projectively Hurewicz
  predicate: is projectively Hurewicz
  negation: is not projectively Hurewicz
  plural: are projectively Hurewicz
  plural_negation: are not projectively Hurewicz
---
## Definition

A space $X$ is **projectively Hurewicz** if every continuous image of $X$ in a
[separable](separable.md) [metrizable](metrizable.md) space is
[Hurewicz](hurewicz.md).

## Motivation

The finite selections in the image must cover each point eventually.
On a completely regular Lindelöf space one can
[lift those selections](../theorems/projectively-hurewicz-completely-regular-lindelof-implies-hurewicz.md)
to arbitrary sequences of open covers. The image condition follows both
from [projective σ-compactness](../theorems/projectively-sigma-compact-implies-projectively-hurewicz.md)
and from the [projective γ property](../theorems/projectively-gamma-implies-projectively-hurewicz.md).
