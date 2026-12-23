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

## Motivation

The indiscrete topology is the coarsest topology on a set, and every function into an indiscrete space is continuous. Every indiscrete space is [compact](../theorems/indiscrete-implies-compact.md), [path connected](../theorems/indiscrete-implies-path-connected.md) and [second countable](../theorems/indiscrete-implies-second-countable.md). It also satisfies the separation conditions that do not ask for points to be distinguished, such as [perfect normality](../theorems/indiscrete-perfectly-normal.md), but an [indiscrete T₀ space has at most one point](../theorems/indiscrete-t0-implies-subsingleton.md). Indiscrete spaces thus show how much a separation axiom depends on [T₀](t0.md).
