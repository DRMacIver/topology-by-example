---
name: Neighbourhood bases and separation under homogeneity when R₀ fails
kind: general
concerns: {properties: [homogeneous, strongly-locally-homogeneous, r0, well-based, hereditarily-collectionwise-normal, strongly-collectionwise-normal, ultranormal]}
status: lean
lean: TopologyByExample.StrongLocalNested.of_not_r0
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
If $X$ fails [R₀](../properties/r0.md), it is
[well-based](../properties/well-based.md),
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md),
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
and [ultranormal](../properties/ultranormal.md).

## Proof

The hypotheses make $X$ a [$C$-space](homogeneous-slh-not-r0-c-space.md).
The interiors of principal upper sets then form a
[base with comparable intersecting members](slh-c-space-nested-base.md).
This gives [well-ordered neighbourhood bases](slh-c-space-well-based.md),
[collectionwise normality in all subspaces](slh-c-space-hereditarily-collectionwise-normal.md),
[strong collectionwise normality](slh-c-space-strongly-collectionwise-normal.md)
and [ultranormality](slh-c-space-ultranormal.md). $\blacksquare$
