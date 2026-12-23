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

This property says that the connectedness of a space depends on only countably many of its points. It generalises having a [dispersion point](../theorems/dispersion-point-implies-countable-dispersion-set.md), and it holds in every [totally disconnected](../theorems/totally-disconnected-implies-countable-dispersion-set.md) space and in every [countable](../theorems/countable-implies-countable-dispersion-set.md) one. Every [subspace of the real line](../theorems/embeddable-in-real-line-implies-has-countable-dispersion-set.md) has it, since removing the rational points leaves a totally disconnected set. The [sphere](../spaces/sphere/index.md) does not have it.
