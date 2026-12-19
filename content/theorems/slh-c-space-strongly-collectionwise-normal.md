---
name: Strongly locally homogeneous C-spaces are strongly collectionwise normal
kind: implication
hypotheses: [strongly-locally-homogeneous, c-space]
conclusion: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.StrongLocalNested.strong
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$C$-space](../properties/c-space.md) is
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md).

## Proof

The [interiors of principal upper sets](slh-c-space-nested-base.md)
form a base in which intersecting members are comparable by inclusion.
Each neighbourhood $R$ of the diagonal therefore contains an
[equivalence relation](nested-base-diagonal.md) $S$ which is itself
a neighbourhood of the diagonal. Transitivity gives
$S\circ S\subseteq S\subseteq R$. $\blacksquare$
