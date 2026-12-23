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

A fully normal space is a [T₁](../theorems/fully-normal-implies-t1.md) space in which every open cover has an open star refinement. Star refinements are the topological counterpart of halving a distance in a metric space, and they connect covers with uniformities. For [Hausdorff](t2.md) spaces full normality is equivalent to [paracompactness](paracompact.md), so the two describe the same class through different kinds of refinement.
