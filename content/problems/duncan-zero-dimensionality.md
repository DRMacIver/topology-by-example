---
name: Is Duncan's space zero dimensional?
origin: literature
status: solved-here
settled_by: Duncan's space is not zero-dimensional, since every nonempty clopen subset of it contains a point of density one.
properties: [zero-dimensional]
cells:
  - {space: duncan-space, property: zero-dimensional}
lean:
  - declaration: TopologyByExample.DuncanSpace.exists_density_eq_one_of_isClopen
    statement: Every nonempty subset of Duncan's space that is both open and closed contains a point of density one.
  - declaration: TopologyByExample.DuncanSpace.not_zeroDimensionalSpace
    statement: Duncan's space is not zero-dimensional.
references:
  - {source: steen-seebach-2e, locator: 'Problem 145, p. 212; Example 136, pp. 153–154'}
---
## Statement

Does [Duncan's space](../spaces/duncan-space/index.md) have a basis of sets that
are both open and closed?

## What is known

It does not. [Every nonempty subset that is both open and closed contains a
point of density one](../spaces/duncan-space/results/clopen-density-one.md),
while the points of density less than one form an open set that contains
[a point of density zero](../spaces/duncan-space/results/quadratic-density-zero.md).
No set that is both open and closed contains that point and lies inside this
open set, so Duncan's space is
[not zero-dimensional](../spaces/duncan-space/zero-dimensional.md).

A search on 1 December 2026 for Duncan's space,
zero-dimensionality, and the numbered problem located no later resolution.
The original Duncan articles were identified through publisher indexes, but
their full texts were not available for this search, so it does not rule out
an earlier answer.
