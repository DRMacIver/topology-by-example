---
property: nowhere-locally-compact
value: true
when: [proper, dense]
status: lean
lean: TopologyByExample.VanDouwen.nowhereLocallyCompact_of_dense
---
Every compact subset $K$ of $S$ is [closed and Hausdorff](kc-square.md).
If it had nonempty interior, it would contain a nonempty open set,
dense in $S$ by [hyperconnectedness](hyperconnected.md). Then $K=S$,
whereas a [dense subspace is not Hausdorff](../results/hausdorff.md).
$\blacksquare$
