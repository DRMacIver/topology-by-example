---
name: Ultraparacompact
role: secondary
cross_ids:
  pi-base: P000146
lean: TopologyByExample.UltraparacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.ultra_iff
forms:
  adjective: ultraparacompact
  predicate: is ultraparacompact
  negation: is not ultraparacompact
  plural: are ultraparacompact
  plural_negation: are not ultraparacompact
---
## Definition

Every open cover of $X$ is refined by a pairwise disjoint open cover of $X$.

## Motivation

In an ultraparacompact space every open cover is refined by a partition into open sets. This is the zero-dimensional form of [paracompactness](paracompact.md). It implies [strong paracompactness](../theorems/ultraparacompact-implies-strongly-paracompact.md) and [ultranormality](../theorems/ultraparacompact-implies-ultranormal.md). It holds in every [ultrametrizable](../theorems/ultrametrizable-implies-ultraparacompact.md) space, and also in the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md), which is not metrizable. The [real line](../spaces/real-line/index.md) is paracompact but not ultraparacompact.
