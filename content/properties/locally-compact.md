---
name: Locally compact
aliases: []
role: secondary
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

A space $X$ is **locally compact** if every neighbourhood of every point $x$
of $X$ contains a compact neighbourhood of $x$; that is, every point has a
neighbourhood base of compact sets.

## Conventions

- The phrase "locally compact" has three common meanings: every point has a
  compact neighbourhood, which is
  [weakly locally compact](weakly-locally-compact.md) here; every point lies in
  an open set with compact closure, which is
  [locally relatively compact](locally-relatively-compact.md) here; and the
  property defined above. They agree for Hausdorff spaces: a
  [weakly locally compact Hausdorff space is regular](../theorems/t2-weakly-locally-compact-implies-regular.md),
  and a
  [weakly locally compact regular space is locally compact](../theorems/regular-weakly-locally-compact-implies-locally-compact.md),
  while
  [locally compact spaces are weakly locally compact](../theorems/locally-compact-implies-weakly-locally-compact.md).
- Some authors also require locally compact spaces to be Hausdorff.
