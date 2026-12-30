---
name: Meagre spaces with preregular neighbourhoods are nowhere locally compact
kind: general
concerns: {properties: [r1, second-category, nowhere-locally-compact]}
status: lean
lean: TopologyByExample.CompactCharts.nowhere_of_meagre
---
## Statement

Suppose $X$ is [meagre in itself](../properties/second-category.md)
and each point has a [preregular](../properties/r1.md) neighbourhood.
Then $X$ is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

A compact subset with nonempty interior would contain a
[compact preregular subset with nonempty interior](compact-interior-preregular-piece.md).
This subset is [completely regular](weakly-locally-compact-r1-implies-completely-regular.md),
hence [regular](completely-regular-implies-regular.md)
and therefore [Baire](countably-compact-regular-implies-baire.md).
Its interior in $X$ is Baire as an open subspace of that compact set,
yet meagre in itself as an open subspace of $X$, a [contradiction](baire-nonempty-implies-second-category.md).
$\blacksquare$
