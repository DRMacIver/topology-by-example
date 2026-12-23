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

In an ultranormal space disjoint closed sets are separated by a clopen set, and not just by disjoint open sets as in a [normal](../theorems/ultranormal-implies-normal.md) space. It implies being [strongly zero-dimensional](../theorems/ultranormal-implies-strongly-zero-dimensional.md), and for [normal](../theorems/normal-strongly-zero-dimensional-implies-ultranormal.md) spaces the two are equivalent. Every [ultraparacompact](../theorems/ultraparacompact-implies-ultranormal.md) space and every [ordinal space](../theorems/ordinal-space-implies-ultranormal.md) is ultranormal. The [ordinal space $\omega_1$](../spaces/omega-one/index.md) is ultranormal but not ultraparacompact.
