---
name: Fully normal
aliases: []
role: main
cross_ids:
  steen-seebach: fully-normal
  pi-base: P000035
lean: TopologyByExample.FullyT4Space X ∧ T1Space X
lean_invariant: TopologyByExample.Homeomorph.fullyNormalSpace_iff
references:
  - {source: steen-seebach-2e, locator: "pp. 23, 165"}
forms:
  adjective: fully normal
  predicate: is fully normal
  negation: is not fully normal
  plural: are fully normal
  plural_negation: are not fully normal
---
## Definition

A space is **fully normal** if it is [fully T₄](fully-t4.md) and [T₁](t1.md).

## Motivation

Full normality was introduced by Tukey in the study of uniform spaces, since a [T₁](t1.md) space is fully normal if and only if the family of all its open covers forms a uniformity (the fine uniformity). By A. H. Stone's theorem, for [Hausdorff](t2.md) spaces full normality is equivalent to [paracompactness](paracompact.md), linking star refinements directly to locally finite refinements and partitions of unity. It strengthens [normality](normal.md) and sits alongside [fully T₄](fully-t4.md) in the covering-property hierarchy.
