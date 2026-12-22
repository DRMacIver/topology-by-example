---
name: Indiscrete
aliases: [trivial topology]
role: secondary
counted: false
cross_ids:
  pi-base: P000129
lean: IndiscreteTopology X
lean_invariant: TopologyByExample.Homeomorph.indiscreteTopology_iff
definition_note:
  note: >-
    The formal definition says that the topology of X is the top element of the lattice of
    topologies, which in Mathlib's order (reverse inclusion) is the topology whose only open sets
    are the empty set and X; IndiscreteTopology.isOpen_iff states it in this form.
  lean: [IndiscreteTopology.isOpen_iff]
references:
  - {source: willard, locator: "3.2(d)", note: "the trivial (indiscrete) topology"}
forms:
  adjective: indiscrete
  predicate: is indiscrete
  negation: is not indiscrete
  plural: are indiscrete
  plural_negation: are not indiscrete
---
## Definition

A space $X$ is **indiscrete** if its only open sets are $\emptyset$ and $X$.

Equivalently, any two points $x, y \in X$ lie in exactly the same open sets: if
some open set contains one of two points but not the other, it is an open set
other than $\emptyset$ and $X$; conversely, if every open set containing a point
contains every other point, a nonempty open set contains every point and is $X$.
