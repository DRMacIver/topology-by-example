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

A biconnected space is [connected](connected.md), but cannot be divided into two connected pieces with more than one point each. Every space with a [dispersion point](../theorems/dispersion-point-implies-biconnected.md) is biconnected, the [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md) being the standard example. Such spaces contain no nondegenerate continuum when they are Hausdorff: every [biconnected Hausdorff space is punctiform](../theorems/biconnected-t2-implies-punctiform.md). No [cut-point space](../theorems/biconnected-implies-not-cut-point-space.md) is biconnected.

## Conventions

- Some authors additionally require a biconnected space to have at least two
  points.
