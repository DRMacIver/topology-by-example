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

Submetacompactness is a common weakening of [metacompactness](../theorems/metacompact-implies-submetacompact.md) and [subparacompactness](../theorems/subparacompact-implies-submetacompact.md). It is still strong enough for several useful conclusions. A [countably compact submetacompact space is compact](../theorems/countably-compact-submetacompact-implies-compact.md), and a [collectionwise normal submetacompact space is paracompact](../theorems/submetacompact-collectionwise-normal-implies-paracompact.md). It implies [countable metacompactness](../theorems/submetacompact-implies-countably-metacompact.md). The [deleted Tychonoff plank](../spaces/deleted-tychonoff-plank/index.md) is countably metacompact but not submetacompact.
