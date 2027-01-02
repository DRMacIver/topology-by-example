---
name: Compact-open inversion on disconnected strongly 2-homogeneous spaces
origin: here
status: solved-here
settled_by: 'The Cantor group with a rigid subgroup doubled, without one point, has all the required properties.'
literature_search: 'A search of the indexed literature on homogeneous Boolean spaces and compact-open inversion did not settle this question.'
studies: [homeomorphism-groups]
properties: [strongly-2-homogeneous, connected, compact-open-homeo-group, compact, discrete]
combinations: [[strongly-2-homogeneous, ~connected, compact-open-homeo-group, ~compact, ~discrete]]
notes: [notes/homeomorphism-groups-study/research.md]
---
## Statement

Does there exist a disconnected [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md)
space, neither compact nor discrete, whose homeomorphisms form a
[topological group in the compact-open topology](../properties/compact-open-homeo-group.md)?

## Answer

Yes. Double the points of a suitable rigid subgroup of the Cantor group and remove one point. The
resulting space,
[the Cantor group with a rigid subgroup doubled, without one point](../spaces/cantor-group-with-rigid-subgroup-doubled-without-a-point/index.md),
is
[strongly $2$-homogeneous](../spaces/cantor-group-with-rigid-subgroup-doubled-without-a-point/strongly-2-homogeneous.md),
[not compact](../spaces/cantor-group-with-rigid-subgroup-doubled-without-a-point/compact.md) and
[not connected](../spaces/cantor-group-with-rigid-subgroup-doubled-without-a-point/connected.md).
The
[compact-open topology](../spaces/cantor-group-with-rigid-subgroup-doubled-without-a-point/compact-open-homeo-group.md)
makes its homeomorphisms a topological group.

Another example places
[copies of a doubled Cantor group along the countable ordinals](../spaces/ladder-of-doubled-cantor-groups/index.md).
Here every homeomorphism also has
[a fixed point](../spaces/ladder-of-doubled-cantor-groups/homeomorphism-fixed-point-property.md).

## Restrictions on any example

Every example is [totally separated](../theorems/strongly-2-homogeneous-not-connected-implies-totally-separated.md).
In particular it is Hausdorff. Homogeneity then gives
[local compactness](../theorems/totally-separated-homogeneous-compact-open-homeo-group-implies-locally-compact.md),
so the space has a [clopen base](../theorems/t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).
No point is isolated, since all points are equivalent and the space is
nondiscrete. The [compactness theorem for metrizable spaces](../theorems/compact-open-metrizable-zero-dimensional-implies-compact.md)
therefore rules out metrizability.
