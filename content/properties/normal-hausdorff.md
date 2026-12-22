---
name: Normal Hausdorff
aliases: []
role: secondary
cross_ids:
  pi-base: P000007
lean: NormalSpace X ∧ T2Space X
lean_invariant: TopologyByExample.PropertyCombinations.NormalHausdorff.invariant
forms:
  adjective: normal Hausdorff
  predicate: is normal Hausdorff
  negation: is not normal Hausdorff
  plural: are normal Hausdorff
  plural_negation: are not normal Hausdorff
---
## Definition

A space $X$ is **normal Hausdorff** if it is [normal](normal.md) and [Hausdorff](t2.md).

## Motivation

Adding the [Hausdorff](t2.md) condition to [normality](normal.md) ensures that points are closed, so disjoint points and closed sets can be separated by continuous real-valued functions via Urysohn's lemma. Every normal Hausdorff space is [completely regular](completely-regular.md) and [T₁](t1.md), and in fact normal [T₁](t1.md) spaces are already Hausdorff. This combination is the classical setting for Urysohn's lemma and the Tietze extension theorem.
