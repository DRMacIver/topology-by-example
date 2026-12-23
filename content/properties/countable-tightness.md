---
name: Countable tightness
aliases: [Countably tight]
cross_ids:
  pi-base: P000081
lean: TopologyByExample.CountablyTightSpace X
lean_invariant: TopologyByExample.Homeomorph.countablyTightSpace_iff
forms:
  noun: countable tightness
  predicate: has countable tightness
  negation: does not have countable tightness
  plural: have countable tightness
  plural_negation: do not have countable tightness
---
## Definition

A space $X$ has **countable tightness** if for every subset $A \subseteq X$ and
every point $x \in \overline{A}$, there is a countable subset $C \subseteq A$
such that $x \in \overline{C}$.

## Motivation

In a countably tight space, a point in the closure of a set is already in the closure of a countable subset, so closures are determined by countable sets even where sequences do not suffice. Every [sequential](../theorems/sequential-implies-countable-tightness.md) space is countably tight, hence every first countable one, and so is every [hereditarily separable](../theorems/hereditarily-separable-implies-countable-tightness.md) space. The [Arens–Fort space](../spaces/arens-fort-space/index.md) is countably tight but not sequential, and the [one-point extension of $\omega_1$](../spaces/omega-one-plus-one/index.md) is not countably tight.
