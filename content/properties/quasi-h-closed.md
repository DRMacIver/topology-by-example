---
name: Quasi-H-closed
role: secondary
counted: false
lean: (TopologyByExample.QuasiHClosedSpace X)
lean_invariant: TopologyByExample.QuasiHClosedSpace.invariant
forms:
  adjective: quasi-H-closed
  predicate: is quasi-H-closed
  negation: is not quasi-H-closed
  plural: are quasi-H-closed
  plural_negation: are not quasi-H-closed
---
## Definition

A space $X$ is **quasi-H-closed** if every open cover $\mathcal U$ of $X$ has a finite subfamily
$\mathcal F$ such that $X=\bigcup_{U\in\mathcal F}\overline U$.

## Motivation

Replacing the members of a finite subcover by their closures gives a property shared by
[compact spaces](../theorems/compact-implies-quasi-h-closed.md)
and [hyperconnected spaces](../theorems/hyperconnected-implies-quasi-h-closed.md).
It is [equivalent](../theorems/quasi-h-closed-dense-union.md)
to asking for a finite subfamily with dense union in each open cover.
[Regularity](../theorems/regular-quasi-h-closed-implies-compact.md)
turns this back into compactness. Like compactness, quasi-H-closedness is preserved by
[arbitrary products](../theorems/quasi-h-closed-products.md).
