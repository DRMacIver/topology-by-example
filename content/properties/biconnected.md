---
name: Biconnected
aliases: []
role: main
cross_ids:
  steen-seebach: biconnected
  pi-base: P000044
lean: TopologyByExample.BiconnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.biconnectedSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 33"}
forms:
  adjective: biconnected
  predicate: is biconnected
  negation: is not biconnected
  plural: are biconnected
  plural_negation: are not biconnected
---
## Definition

A space $X$ is **biconnected** if it is [connected](connected.md) and cannot be
partitioned into two connected subsets each containing at least two points. In
particular the empty space and every one-point space are biconnected.

## Motivation

Biconnectedness captures a fragile form of [connectedness](connected.md) in which a space cannot be split into two nontrivial connected pieces. It was introduced by Knaster and Kuratowski alongside spaces that [have a dispersion point](has-dispersion-point.md): every connected space with a dispersion point is biconnected, and a central question in continuum theory was whether every biconnected space must have a dispersion point (which turns out to be false, even among planar subspaces). Biconnected spaces therefore test the gap between connectedness and the existence of rich connected subspaces.

## Conventions

- Some authors additionally require a biconnected space to have at least two
  points.
