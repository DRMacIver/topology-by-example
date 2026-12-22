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

Full T₄ is the separation-free core of [full normality](fully-normal.md), expressing the existence of open star refinements without imposing the [T₁](t1.md) axiom. Every fully T₄ space is [normal](normal.md), and by A. H. Stone's theorem a [Hausdorff](t2.md) space is fully T₄ if and only if it is [paracompact](paracompact.md). Separating the covering condition from T₁ makes it possible to track how star refinements behave in non-Hausdorff spaces.
