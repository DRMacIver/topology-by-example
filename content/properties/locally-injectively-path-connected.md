---
name: Locally injectively path connected
role: main
cross_ids:
  steen-seebach: locally-arc-connected
  pi-base: P000043
lean: TopologyByExample.LocallyInjectivelyPathConnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyInjectivelyPathConnectedSpace_iff
references:
  - {source: steen-seebach-2e, locator: "p. 30"}
forms:
  adjective: locally injectively path connected
  predicate: is locally injectively path connected
  negation: is not locally injectively path connected
  plural: are locally injectively path connected
  plural_negation: are not locally injectively path connected
---
## Definition

A space $X$ is **locally injectively path connected** if every point has a neighbourhood base
of open [injectively path connected](injectively-path-connected.md) sets: for every point $x \in X$ and
every open set $U$ containing $x$, there is an open set $V$ with
$x \in V \subseteq U$ that is injectively path connected in its subspace topology.

Equivalently, the topology of $X$ has a base of open sets that are injectively path connected
in their subspace topologies. If every point has a neighbourhood base of open
injectively path connected sets, then every open set is the union of the open injectively path connected
subsets it contains; conversely, the members of a base of open injectively path connected sets
containing a point $x$ form a neighbourhood base at $x$.

## Motivation

Local arc connectedness is the local counterpart of [arc connectedness](arc-connected.md), ensuring that every point has arbitrarily small open neighbourhoods in which any two points can be joined by an embedded arc. It implies [local path connectedness](locally-path-connected.md) and [local connectedness](locally-connected.md), and in [$T_2$](t2.md) spaces local arc connectedness and local path connectedness coincide. In non-Hausdorff spaces the two can diverge, so local arc connectedness captures the stronger requirement of locally embedded intervals.

## Conventions

- Some authors call this property *locally arc connected*, using "arc" for an
  injective path. Here an arc is an embedding of $[0, 1]$, and
  [local arc connectedness](locally-arc-connected.md) asks for arcs in that sense.
