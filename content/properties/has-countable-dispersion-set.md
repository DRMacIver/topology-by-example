---
name: Has a countable dispersion set
aliases: []
role: main
lean: TopologyByExample.HasCountableDispersionSet X
lean_invariant: TopologyByExample.Homeomorph.hasCountableDispersionSet_iff
forms:
  adjective: having a countable dispersion set
  predicate: has a countable dispersion set
  negation: has no countable dispersion set
  plural: have countable dispersion sets
  plural_negation: have no countable dispersion sets
---
## Definition

A space $X$ **has a countable dispersion set** if there is a countable subset
$D\subseteq X$ such that $X\setminus D$, with its subspace topology, is
[totally disconnected](totally-disconnected.md).

## Motivation

Having a countable dispersion set generalises [having a dispersion point](has-dispersion-point.md) from a single point to a countable set whose removal shatters all nontrivial [connected](connected.md) subsets. It measures how fragile a space's connectedness is: even an uncountable connected space can have its connectedness entirely supported by a countable subset. The property sits between having a dispersion point and arbitrary connected spaces, distinguishing spaces with thin connectedness structure from robust continua.
