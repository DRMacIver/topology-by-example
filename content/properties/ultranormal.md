---
name: 'Ultranormal'
aliases: []
role: secondary
cross_ids:
  pi-base: P000218
lean: TopologyByExample.UltranormalSpace X
lean_invariant: TopologyByExample.Homeomorph.ultranormal_iff
forms:
  adjective: 'ultranormal'
  predicate: 'is ultranormal'
  negation: 'is not ultranormal'
  plural: 'are ultranormal'
  plural_negation: 'are not ultranormal'
---
## Definition

A space $X$ is **ultranormal** if for any disjoint closed sets $A,B$
there is a clopen set $U$ with $A \subseteq U$ and $B \subseteq X \setminus U$.

## Motivation

Ultranormality strengthens [normality](normal.md) by requiring disjoint closed
sets to be separated by a clopen set rather than merely by disjoint open sets.
For [T₁](t1.md) spaces it coincides with having large inductive dimension at
most $0$, and it is implied by [ultraparacompactness](ultraparacompact.md) and
by [ultrametrizability](ultrametrizable.md).
