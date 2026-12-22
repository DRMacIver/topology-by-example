---
name: Indiscrete
aliases: [trivial topology]
role: secondary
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

## Motivation

The indiscrete topology is the coarsest topology on any set, dual to the [discrete](discrete.md) topology as the finest. Every indiscrete space is [compact](compact.md), [hyperconnected](hyperconnected.md), and [hereditarily connected](hereditarily-connected.md), and every function into an indiscrete space is continuous. Indiscrete spaces with at least two points fail [$T_0$](t0.md) and serve as the simplest examples of non-Hausdorff behaviour and minimal topologies.
