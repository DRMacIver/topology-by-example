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
