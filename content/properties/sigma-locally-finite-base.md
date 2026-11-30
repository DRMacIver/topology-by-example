---
name: Has a σ-locally finite base
aliases: []
role: secondary
cross_ids:
  steen-seebach: sigma-locally-finite-base
  pi-base: P000054
lean: TopologyByExample.SigmaLocallyFiniteBase X
lean_invariant: TopologyByExample.Homeomorph.sigmaLocallyFiniteBase_iff
references:
  - {source: steen-seebach-2e, locator: "p. 37", note: "definition"}
forms:
  noun: σ-locally finite base
  predicate: has a σ-locally finite base
  negation: has no σ-locally finite base
  plural: have a σ-locally finite base
  plural_negation: have no σ-locally finite base
---
## Definition

A space $X$ has a **σ-locally finite base** if it has a topological basis
$\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n$ such that each family
$\mathcal B_n$ is locally finite in $X$: every point of $X$ has a neighbourhood
meeting only finitely many members of $\mathcal B_n$.
