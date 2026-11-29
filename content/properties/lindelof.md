---
name: Lindelöf
aliases: [finally compact]
cross_ids:
  steen-seebach: lindelof
  pi-base: P000018
  mathlib: LindelofSpace
lean: LindelofSpace X
---
## Definition

A space $X$ is **Lindelöf** if every open cover of $X$ has a countable
subcover. No separation axiom is included.

## Conventions

- Mathlib's `LindelofSpace` is this notion, stated with filters (every
  nontrivial filter with the countable intersection property has a cluster
  point); Mathlib proves it equivalent to the cover form. Mathlib's
  `HereditarilyLindelofSpace` (every subspace Lindelöf) is stronger.
- *Counterexamples in Topology* (both editions) and π-Base include no
  separation axiom, as here. Some authors do: Engelking's *General Topology*,
  for example, defines Lindelöf spaces to be regular. Results quoted from such
  sources need that hypothesis checked.
- The second edition of the book records the Russian name "finally compact".
