---
name: A necessary condition for homogeneity of fan test bouquets
kind: transfer
operator: fan-test-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.homogeneous, arg1.sequential]
status: lean
lean: TopologyByExample.LiphamBouquet.homogeneous_labels
lean_proof: "fun _ ↦ TopologyByExample.LiphamBouquet.homogeneous_labels X"
---
## Statement

For nonempty $X$, if the [fan test bouquet](../operators/fan-test-bouquet.md)
over $X$ is homogeneous, then $X$ is sequential.

## Proof

Choose a copy of the [fan test tree](../spaces/fan-test-tree/sequential.md).
Removing its closed set of attachment points leaves a nonempty open
sequential subspace of the bouquet. By homogeneity its translates cover
the bouquet. A sequentially closed set is relatively closed on each
member of this open cover, hence closed. Thus the bouquet is sequential,
and so is its [closed subspace](fan-test-bouquet-convergence.md) $X$. $\blacksquare$
