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

## Motivation

Subparacompactness sits between [paracompactness](paracompact.md) and [submetacompactness](submetacompact.md), and for [regular](regular.md) spaces it is equivalent to every open cover having a $\sigma$-discrete closed refinement. Every [developable](developable.md) space and every paracompact Hausdorff space is subparacompact. The property is especially useful in generalised metric space theory, where it combines with collectionwise normality or base conditions to characterise metrizability and paracompactness.
