---
name: Regular Hausdorff
aliases: []
role: secondary
cross_ids:
  pi-base: P000005
lean: RegularSpace X ∧ T2Space X
lean_invariant: TopologyByExample.PropertyCombinations.RegularHausdorff.invariant
forms:
  adjective: regular Hausdorff
  predicate: is regular Hausdorff
  negation: is not regular Hausdorff
  plural: are regular Hausdorff
  plural_negation: are not regular Hausdorff
---
## Definition

A space $X$ is **regular Hausdorff** if it is [regular](regular.md) and [Hausdorff](t2.md).

## Motivation

Combining [regularity](../theorems/regular-hausdorff-implies-regular.md) with the [Hausdorff](../theorems/regular-hausdorff-implies-t2.md) axiom separates points from each other as well as from closed sets. Such a space satisfies the [Urysohn](urysohn.md) axiom. The combination is the usual starting point for metrization, since every [second countable](second-countable.md) regular Hausdorff space is [metrizable](metrizable.md). The [half-disc topology](../spaces/half-disc/index.md) is Hausdorff but not regular, and an [indiscrete pair of points](../spaces/indiscrete-pair/index.md) is regular but not Hausdorff.
