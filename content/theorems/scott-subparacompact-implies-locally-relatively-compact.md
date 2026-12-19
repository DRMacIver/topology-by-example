---
name: Subparacompact Scott spaces are locally relatively compact
kind: implication
hypotheses: [scott, subparacompact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ScottTopologySpace.local_of_subpara
---
## Statement

Every [subparacompact](../properties/subparacompact.md) space with the
[Scott topology](../properties/scott.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Use the [open partition into principal upper sets](scott-subparacompact-implies-ultraparacompact.md).
Each part is closed since the others are open. It is compact since
any member of an open cover of the part containing its least point
covers the whole part. This gives a closed compact neighbourhood of
every point. $\blacksquare$
