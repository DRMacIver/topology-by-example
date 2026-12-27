---
name: Projectively Rothberger
aliases: [projective Rothberger property]
role: secondary
counted: false
lean: (TopologyByExample.ProjectivelyRothberger X)
lean_invariant: TopologyByExample.Projectively.invariant
forms:
  adjective: projectively Rothberger
  predicate: is projectively Rothberger
  negation: is not projectively Rothberger
  plural: are projectively Rothberger
  plural_negation: are not projectively Rothberger
---
## Definition

A space $X$ is **projectively Rothberger** if every continuous image of $X$ in a
[separable](separable.md) [metrizable](metrizable.md) space is
[Rothberger](rothberger.md).

## Motivation

On a completely regular Lindelöf space, the image condition
[gives the Rothberger property](../theorems/projectively-rothberger-completely-regular-lindelof-implies-rothberger.md).
In the presence of [projective σ-compactness](../theorems/projectively-sigma-compact-projectively-rothberger-implies-functionally-countable.md)
it says exactly that continuous real functions have countable range.
The converse holds because
[functionally countable spaces are projectively γ](../theorems/functionally-countable-implies-projectively-gamma.md).
Under [Borel’s conjecture](../theorems/borel-conjecture-projectively-rothberger-implies-functionally-countable.md)
the latter conclusion holds without the σ-compactness assumption.
