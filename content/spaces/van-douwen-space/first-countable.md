---
value: false
status: lean
lean: TopologyByExample.VanDouwen.not_firstCountableTopology
lean_proof: TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
---
In a first-countable space, if distinct points cannot be separated by disjoint
neighbourhoods, choose decreasing countable local bases at the two points.
Choose a point from each pair of corresponding neighbourhoods. The resulting
sequence converges to both points. Thus first countability and
[unique sequential limits](results/unique-sequential-limits.md) would make
$X$ Hausdorff. This contradicts its [hyperconnectedness](hyperconnected.md),
since $X$ has more than one point. $\blacksquare$
