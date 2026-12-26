---
property: torsion-free-homology
value: true
when: [integral]
status: lean
lean: TopologyByExample.BlowUp.Examples.homology
lean_proof: "(TopologyByExample.BlowUp.Examples.homology k r).mpr h_integral"
---
In these cases the [initial order complex is acyclic](connected.md).
Its integral homology is therefore torsion free, a property
[preserved by the construction](../../../theorems/blow-up-around-torsion.md).
$\blacksquare$
