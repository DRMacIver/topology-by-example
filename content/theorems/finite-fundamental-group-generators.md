---
name: Every finite space has finitely generated fundamental groups
kind: implication
hypotheses: [finite]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.AlexandrovLoops.finiteFG
---
## Statement

A [finite](../properties/finite.md) space has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

A finite space has least open neighbourhoods. The
[generators given by upward steps](alexandrov-fundamental-group-generators.md)
are indexed by a subset of the ordered pairs of points, so there are
only finitely many of them. $\blacksquare$
