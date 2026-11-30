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

- The phrase "locally compact" is used for three different properties: every
  point has a compact neighbourhood, which is
  [weakly locally compact](weakly-locally-compact.md) here; every point lies in
  an open set with compact closure, which is
  [locally relatively compact](locally-relatively-compact.md) here; and the
  property defined above. Since
  [locally compact spaces are weakly locally compact](../theorems/locally-compact-implies-weakly-locally-compact.md),
  [weakly locally compact Hausdorff spaces are regular](../theorems/t2-weakly-locally-compact-implies-regular.md)
  and
  [weakly locally compact regular spaces are locally compact](../theorems/regular-weakly-locally-compact-implies-locally-compact.md),
  the property defined above agrees with weak local compactness for Hausdorff
  spaces.
- Some authors also require locally compact spaces to be Hausdorff.
