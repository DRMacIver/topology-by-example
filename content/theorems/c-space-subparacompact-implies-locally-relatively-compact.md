---
name: Subparacompact C-spaces are locally relatively compact
kind: implication
hypotheses: [c-space, subparacompact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CSpace.local_of_subpara
---
## Statement

Every [subparacompact](../properties/subparacompact.md)
[$C$-space](../properties/c-space.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The [partition into open principal upper sets](c-space-subparacompact-implies-ultraparacompact.md)
has closed parts since the complement of each is a union of the others.
Each part is compact since every open neighbourhood of its least point
contains the part. Thus every point has a closed compact neighbourhood.
$\blacksquare$
