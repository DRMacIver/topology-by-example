---
name: Simple connectivity of rationally acyclic spaces with partial lifts and finite generation
kind: implication
hypotheses: [partial-lifts, rationally-acyclic, finitely-generated-fundamental-group]
conclusion: simply-connected
status: lean
lean: TopologyByExample.LiftedGroups.simplyConnected_of_rationallyAcyclic
---
## Statement

Suppose $X$ is [rationally acyclic](../properties/rationally-acyclic.md)
and has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
admitting [partial lifts through free groups](../properties/partial-lifts.md).
Then $X$ is [simply connected](../properties/simply-connected.md).

## Proof

The partial lifts and rational acyclicity give
[trivial first homology](partial-lifts-rationally-acyclic-trivial-first-homology.md).
Finite generation now makes each fundamental group
[trivial](partial-lifts-perfect-fundamental-group.md).
The space is nonempty and path connected by rational acyclicity.
$\blacksquare$
