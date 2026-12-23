---
name: Toronto
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000219
lean: TopologyByExample.TorontoSpace X
lean_invariant: TopologyByExample.TorontoSpace.invariant
forms:
  adjective: Toronto
  predicate: is Toronto
  negation: is not Toronto
  plural: are Toronto
  plural_negation: are not Toronto
---
## Definition

A space $X$ is **Toronto** if every subset $Y\subseteq X$ with $|Y|=|X|$ is homeomorphic to $X$ in its subspace topology.

## Motivation

In a Toronto space every subspace of full cardinality is homeomorphic to the whole space. Every [finite](../theorems/finite-implies-toronto.md) space is Toronto for trivial reasons, and every [discrete](../theorems/discrete-implies-toronto.md), [indiscrete](../theorems/indiscrete-implies-toronto.md) and [cofinite](../theorems/has-cofinite-topology-implies-toronto.md) topology is Toronto because the subspaces have the same description. The [cocountable topology on the reals](../spaces/cocountable-reals/index.md) is another example. Under other hypotheses little remains: an [ordinal space that is Toronto is discrete](../theorems/ordinal-space-toronto-implies-discrete.md), and an [infinite Toronto space has no cut points](../theorems/infinite-toronto-implies-no-cut-point.md).
