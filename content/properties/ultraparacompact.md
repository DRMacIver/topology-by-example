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

Every open cover of $X$ has a pairwise disjoint open refinement.

## Motivation

Ultraparacompactness is the zero-dimensional counterpart of
[paracompactness](paracompact.md), replacing locally finite open refinements
with pairwise disjoint open refinements, which are necessarily clopen
partitions. Every ultraparacompact space is
[zero-dimensional](zero-dimensional.md), [ultranormal](ultranormal.md), and
paracompact, and the property holds for all
[ultrametrizable](ultrametrizable.md) spaces and for [Lindelöf](lindelof.md)
zero-dimensional spaces.
