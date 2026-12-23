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

Regular Hausdorff spaces (often called $T_3$ spaces) combine the point-separation of [Hausdorff](t2.md) spaces with the local closed-neighbourhood bases of [regular](regular.md) spaces. This combination is the standard baseline for many classical theorems: for instance, every [second countable](second-countable.md) regular Hausdorff space is [metrizable](metrizable.md) by Urysohn's metrization theorem. In the separation hierarchy, regular Hausdorff sits strictly between Hausdorff and [completely regular](completely-regular.md) Hausdorff.
