---
name: Locally arc connected
aliases: []
role: main
cross_ids:
  steen-seebach: locally-arc-connected
  pi-base: P000043
lean: TopologyByExample.LocallyArcConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyArcConnectedSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 30"}
forms:
  adjective: locally arc connected
  predicate: is locally arc connected
  negation: is not locally arc connected
  plural: are locally arc connected
  plural_negation: are not locally arc connected
---
## Definition

A space $X$ is **locally arc connected** if every point has a neighbourhood base
of open [arc connected](arc-connected.md) sets: for every point $x \in X$ and
every open set $U$ containing $x$, there is an open set $V$ with
$x \in V \subseteq U$ that is arc connected in its subspace topology.

Equivalently, the topology of $X$ has a base of open sets that are arc connected
in their subspace topologies. If every point has a neighbourhood base of open
arc connected sets, then every open set is the union of the open arc connected
subsets it contains; conversely, the members of a base of open arc connected sets
containing a point $x$ form a neighbourhood base at $x$.

## Motivation

Local arc connectedness is the local counterpart of [arc connectedness](arc-connected.md), ensuring that every point has arbitrarily small open neighbourhoods in which any two points can be joined by an embedded arc. It implies [local path connectedness](locally-path-connected.md) and [local connectedness](locally-connected.md), and in [$T_2$](t2.md) spaces local arc connectedness and local path connectedness coincide. In non-Hausdorff spaces the two can diverge, so local arc connectedness captures the stronger requirement of locally embedded intervals.
