---
name: Strongly KC
aliases: []
role: secondary
cross_ids:
  pi-base: P000103
lean: TopologyByExample.StronglyKCSpace X
lean_invariant: TopologyByExample.Homeomorph.stronglyKCSpace_iff
forms:
  adjective: strongly KC
  predicate: is strongly KC
  negation: is not strongly KC
  plural: are strongly KC
  plural_negation: are not strongly KC
---
## Definition

A space $X$ is **strongly KC** if every
[countably compact](countably-compact.md) subspace of $X$ is closed in $X$.

## Motivation

Being strongly KC strengthens the KC property (every compact subset is closed) by requiring all [countably compact](countably-compact.md) subspaces to be closed. It is strictly stronger than KC and independent of the [Hausdorff](t2.md) axiom: a Hausdorff space can fail to be strongly KC, while a strongly KC space need not be Hausdorff. The property is useful when analysing weak separation axioms and the closure of countably compact sets in non-first-countable spaces.
