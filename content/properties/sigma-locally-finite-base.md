---
name: Has a σ-locally finite base
aliases: []
role: main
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

A family $\mathcal{F}$ of subsets of a space $X$ is *locally finite* if every
point of $X$ has a neighbourhood meeting only finitely many members of
$\mathcal{F}$. A space $X$ **has a σ-locally finite base** if its topology has
a base $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ where each
family $\mathcal{B}_n$ is locally finite.
