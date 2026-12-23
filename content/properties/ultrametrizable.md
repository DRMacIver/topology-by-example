---
name: 'Ultrametrizable'
aliases: []
role: secondary
cross_ids:
  pi-base: P000220
lean: TopologyByExample.UltrametrizableSpace X
lean_invariant: TopologyByExample.Homeomorph.ultrametrizable_iff
forms:
  adjective: 'ultrametrizable'
  predicate: 'is ultrametrizable'
  negation: 'is not ultrametrizable'
  plural: 'are ultrametrizable'
  plural_negation: 'are not ultrametrizable'
---
## Definition

A space is **ultrametrizable** if its topology is induced by an
*ultrametric*, a metric $d$ satisfying
$$
d(x,z) \le \max\{d(x,y),d(y,z)\}
$$
for all $x,y,z$.

## Motivation

An ultrametric satisfies the strong triangle inequality $d(x,z) \le \max(d(x,y), d(y,z))$, which makes every open ball closed as well. Every ultrametrizable space is therefore [ultraparacompact](../theorems/ultrametrizable-implies-ultraparacompact.md), and it is also [linearly orderable](../theorems/ultrametrizable-implies-linearly-orderable.md). The [ultraparacompact metrizable](../theorems/metrizable-ultraparacompact-implies-ultrametrizable.md) spaces are exactly the ultrametrizable ones. The [rationals](../spaces/rationals/index.md), the [Cantor set](../spaces/cantor-set/index.md) and the [Baire space $\mathbb N^{\mathbb N}$](../spaces/baire-space/index.md) are examples.
