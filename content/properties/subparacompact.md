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

Subparacompactness asks for a sequence of open refinements such that each point lies in exactly one member of at least one of them. No refinement has to be locally finite, as it does for [paracompactness](paracompact.md). For [normal](../theorems/normal-paracompact-implies-subparacompact.md) spaces paracompactness implies it. It also holds in every [semimetrizable](../theorems/semimetrizable-implies-subparacompact.md) and every [developable](../theorems/developable-implies-subparacompact.md) space, whether or not the space is paracompact: the [Niemytzki plane](../spaces/niemytzki-plane/index.md) is subparacompact but not paracompact. The property implies [submetacompactness](../theorems/subparacompact-implies-submetacompact.md).
