---
name: Has a dispersion point
aliases: []
role: main
cross_ids:
  steen-seebach: has-dispersion-point
  pi-base: P000045
lean: TopologyByExample.HasDispersionPoint X
lean_invariant: TopologyByExample.Homeomorph.hasDispersionPoint_iff
references:
  - {source: steen-seebach-2e, locator: "p. 33"}
forms:
  adjective: having a dispersion point
  predicate: has a dispersion point
  negation: has no dispersion point
  plural: have dispersion points
  plural_negation: have no dispersion points
---
## Definition

A space $X$ **has a dispersion point** if it is [connected](connected.md) and
contains a point $p$ such that $X \setminus \{p\}$, with its subspace topology,
is [totally disconnected](totally-disconnected.md). Such a point $p$ is called a
*dispersion point* of $X$. In particular, the empty space has no dispersion
point, while every one-point space has one.
