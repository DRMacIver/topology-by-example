---
name: Strongly locally homogeneous C-spaces are well-based
kind: implication
hypotheses: [strongly-locally-homogeneous, c-space]
conclusion: well-based
status: lean
lean: TopologyByExample.StrongLocalNested.wellBased
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$C$-space](../properties/c-space.md) is
[well-based](../properties/well-based.md).

## Proof

At each point the [basic neighbourhoods form a chain](slh-c-space-nested-base.md).
[Selecting a decreasing well-ordered subfamily](nested-base-well-based.md)
gives a neighbourhood base there. $\blacksquare$
