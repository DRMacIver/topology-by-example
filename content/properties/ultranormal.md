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
