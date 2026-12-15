---
name: Locally arc connected
aliases: [locally injectively path connected]
role: main
cross_ids:
  steen-seebach: locally-arc-connected
  pi-base: P000043
lean: TopologyByExample.LocallyInjectivelyPathConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyInjectivelyPathConnectedSpace_iff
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
