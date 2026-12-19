---
name: Strongly locally homogeneous C-spaces are hereditarily collectionwise normal
kind: implication
hypotheses: [strongly-locally-homogeneous, c-space]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.StrongLocalNested.hereditary
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$C$-space](../properties/c-space.md) is
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

The [interiors of principal upper sets](slh-c-space-nested-base.md)
form a base in which intersecting members are comparable by inclusion.
This [gives collectionwise normality in every subspace](nested-base-hereditarily-collectionwise-normal.md). $\blacksquare$
