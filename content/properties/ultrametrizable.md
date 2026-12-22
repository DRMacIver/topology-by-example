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

Ultrametrizability is the non-Archimedean strengthening of
[metrizability](metrizable.md), arising naturally in $p$-adic analysis,
valuation theory, and spaces of infinite sequences. Because open balls of the
same radius are either disjoint or equal and every open ball is clopen, every
ultrametrizable space is [zero-dimensional](zero-dimensional.md) and
[ultraparacompact](ultraparacompact.md).
