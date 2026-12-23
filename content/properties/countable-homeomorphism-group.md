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

Counting the symmetries of a topological space measures how much rigidity its topology enforces. Most familiar spaces such as $\mathbb{R}$ or infinite discrete spaces have uncountably many autohomeomorphisms, whereas [rigid](rigid.md) spaces and spaces with a [finite homeomorphism group](finite-homeomorphism-group.md) sit at the opposite extreme. Having a countable homeomorphism group is the natural intermediate threshold, capturing spaces whose symmetry group is non-trivial yet still small enough to be enumerated.
