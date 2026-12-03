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

## Conventions

- Some authors additionally require a biconnected space to have at least two
  points.
