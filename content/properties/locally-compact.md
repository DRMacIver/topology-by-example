---
name: Locally compact
aliases: []
cross_ids:
  pi-base: P000130
  mathlib: LocallyCompactSpace
lean: LocallyCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyCompactSpace_iff
references:
  - {source: willard, locator: "18.1", note: "definition"}
  - {source: encyclopedia-general-topology, locator: "Article d-5, p. 170", note: "requires locally compact spaces to be Hausdorff"}
forms:
  adjective: locally compact
  predicate: is locally compact
  negation: is not locally compact
  plural: are locally compact
  plural_negation: are not locally compact
---
## Definition

A *neighbourhood* of a point $x$ in a space $X$ is a set that contains an open
set containing $x$. A space $X$ is **locally compact** if every neighbourhood of
every point $x \in X$ contains a compact neighbourhood of $x$; that is, every
point has a neighbourhood base of compact sets.

## Motivation

Local compactness captures the local finiteness of Euclidean spaces and manifolds without requiring the whole space to be [compact](compact.md). In the [Hausdorff](t2.md) setting it ensures that the space embeds as an open dense subset of a compact Hausdorff space (its one-point compactification) and makes function spaces with the compact-open topology well behaved. It is stronger than being [weakly locally compact](weakly-locally-compact.md) in general, though the two coincide for Hausdorff and [regular](regular.md) spaces.

## Conventions

- The phrase "locally compact" has three common meanings: every point has a
  compact neighbourhood, which is
  [weakly locally compact](weakly-locally-compact.md) here; every point lies in
  an open set with compact closure, which is
  [locally relatively compact](locally-relatively-compact.md) here; and the
  property defined above. Each of the last two implies the first, since
  [locally relatively compact spaces are weakly locally compact](../theorems/locally-relatively-compact-implies-weakly-locally-compact.md)
  and
  [locally compact spaces are weakly locally compact](../theorems/locally-compact-implies-weakly-locally-compact.md).
  For Hausdorff spaces the three agree:
  [weakly locally compact Hausdorff spaces are regular](../theorems/t2-weakly-locally-compact-implies-regular.md),
  and weakly locally compact regular spaces are both
  [locally relatively compact](../theorems/regular-weakly-locally-compact-implies-locally-relatively-compact.md)
  and [locally compact](../theorems/regular-weakly-locally-compact-implies-locally-compact.md).
- Some authors also require locally compact spaces to be Hausdorff.
