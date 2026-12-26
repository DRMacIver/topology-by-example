---
property: torsion-free-homology
value: false
when: [acyclic, suspension]
status: lean
lean: TopologyByExample.CWZeroExtension.homology
lean_proof: "fun h ↦ h_suspension ((TopologyByExample.CWZeroExtension.homology m s o).mp h).1"
---
The suspension introduces an element of order two in the
[second integral homology of $X$](../../../spaces/four-square-torsion-wedge/torsion-free-homology.md).
It survives in $Z$ by the [direct sum formula](../results/homology.md). $\blacksquare$
