---
name: Submetacompact
role: secondary
cross_ids:
  pi-base: P000194
lean: TopologyByExample.SubmetacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.submeta_iff
forms:
  adjective: submetacompact
  predicate: is submetacompact
  negation: is not submetacompact
  plural: are submetacompact
  plural_negation: are not submetacompact
---
## Definition

For every open cover $\mathcal U$ of $X$ there is a sequence $(\mathcal V_n)_{n\in\mathbb N}$ of open covers refining $\mathcal U$ such that each $x\in X$ belongs to only finitely many members of $\mathcal V_n$ for some $n$ depending on $x$.

## Motivation

Submetacompactness (also known as $\theta$-refinability) is a common generalisation of [metacompactness](metacompact.md) and [subparacompactness](subparacompact.md) in the hierarchy of covering properties. It weakens point-finiteness to a countable sequence of open refinements, retaining enough control over covers to yield strong metrization and compactness theorems. In particular, every [countably compact](countably-compact.md) submetacompact space is compact, and every [developable](developable.md) space is submetacompact.
