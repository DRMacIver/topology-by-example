---
name: Subparacompact
role: secondary
cross_ids:
  pi-base: P000115
lean: TopologyByExample.SubparacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.subpara_iff
forms:
  adjective: subparacompact
  predicate: is subparacompact
  negation: is not subparacompact
  plural: are subparacompact
  plural_negation: are not subparacompact
---
## Definition

For every open cover $\mathcal U$ of $X$ there is a sequence $(\mathcal V_n)_{n\in\mathbb N}$ of open covers refining $\mathcal U$ such that each $x\in X$ belongs to exactly one member of $\mathcal V_n$ for some $n$ depending on $x$.
