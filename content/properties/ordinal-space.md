---
name: Ordinal space
aliases: []
role: secondary
cross_ids:
  pi-base: P000190
lean: TopologyByExample.OrdinalTopologySpace X
lean_invariant: TopologyByExample.Homeomorph.ordinalTopology_iff
forms:
  adjective: ordinal space
  predicate: is an ordinal space
  negation: is not an ordinal space
  plural: are ordinal spaces
  plural_negation: are not ordinal spaces
---
## Definition

An **ordinal space** is a space whose topology is the [order topology](linearly-orderable.md)
of some well order. Equivalently, it is homeomorphic to an ordinal with its
order topology, since each well order is order-isomorphic to an ordinal.

## Motivation

Ordinal spaces are a fundamental source of examples and counterexamples in general topology, illustrating the difference between [compactness](compact.md), [countable compactness](countably-compact.md), and [paracompactness](paracompact.md). Every ordinal space is [linearly orderable](linearly-orderable.md), [locally compact](locally-compact.md), [zero-dimensional](zero-dimensional.md), and [collectionwise normal](collectionwise-normal.md), yet an uncountable ordinal space such as $\omega_1$ fails to be [metrizable](metrizable.md) or paracompact. Their products and subspaces also yield classic examples of failures of normality and hereditary properties.
