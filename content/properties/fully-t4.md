---
name: Fully T₄
aliases: []
role: main
cross_ids:
  steen-seebach: fully-t4
  pi-base: P000034
lean: TopologyByExample.FullyT4Space X
lean_invariant: TopologyByExample.Homeomorph.fullyT4Space_iff
references:
  - {source: steen-seebach-2e, locator: "pp. 23, 165"}
forms:
  adjective: fully T₄
  predicate: is fully T₄
  negation: is not fully T₄
  plural: are fully T₄
  plural_negation: are not fully T₄
---
## Definition

Given an open cover $\mathcal{U}$ of a space $X$, an open cover $\mathcal{V}$ of
$X$ is an *open point-star refinement* of $\mathcal{U}$ if for each point
$x \in X$, the union of all members of $\mathcal{V}$ containing $x$ is contained
in some member of $\mathcal{U}$.

A space $X$ is **fully T₄** if every open cover of $X$ has an open point-star
refinement.

## Motivation

This is [full normality](../theorems/fully-normal-implies-fully-t4.md) without the [T₁](t1.md) axiom: every open cover has an open star refinement. It implies [normality](../theorems/fully-t4-implies-normal.md) and [paracompactness](../theorems/fully-t4-implies-paracompact.md), and [conversely every normal paracompact space is fully T₄](../theorems/normal-paracompact-implies-fully-t4.md). The [Sierpiński space](../spaces/sierpinski-space/index.md) is fully T₄ but not T₁. The [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md) is paracompact but not fully T₄.
