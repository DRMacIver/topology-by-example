---
name: Under GCH, Hausdorff Toronto spaces are discrete
kind: implication
hypotheses: [t2, toronto]
conclusion: discrete
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoTraces.discrete
---
## Statement

Assume [GCH](../axioms/gch.md). Every [Hausdorff](../properties/t2.md)
[Toronto space](../properties/toronto.md) is
[discrete](../properties/discrete.md).

## Proof

A finite Hausdorff space is discrete. In the infinite case
[at most one point is nonisolated](gch-toronto-nonisolated-neighbourhoods.md).
Deleting it if necessary leaves a discrete subspace of full cardinality. $\blacksquare$
