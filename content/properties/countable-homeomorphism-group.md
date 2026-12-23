---
name: Countable homeomorphism group
aliases: [countably many autohomeomorphisms]
role: secondary
lean: TopologyByExample.CountableHomeomorphismGroup X
lean_invariant: TopologyByExample.Homeomorph.countableHomeomorphismGroup_iff
forms:
  noun: a countable homeomorphism group
  predicate: has a countable homeomorphism group
  negation: does not have a countable homeomorphism group
  plural: have a countable homeomorphism group
  plural_negation: do not have a countable homeomorphism group
---
## Definition

A space $X$ has a **countable homeomorphism group** if the group $\mathrm{Homeo}(X)$
of all autohomeomorphisms $h \colon X \to X$ is countable (finite or countably
infinite).

Every space with a [finite homeomorphism group](finite-homeomorphism-group.md)
has a countable homeomorphism group.

## Motivation

Counting its autohomeomorphisms is a way of measuring how symmetric a space is. A countable homeomorphism group is a weakening of a [finite](../theorems/finite-homeo-implies-countable-homeo.md) one, and in particular holds in every [rigid](rigid.md) space. A [homogeneous space with this property is countable](../theorems/homogeneous-countable-homeo-implies-countable.md), and a [discrete one is finite](../theorems/discrete-countable-homeo-implies-finite.md). The [real line](../spaces/real-line/index.md) does not have it.
