---
property: torsion-free-homology
value: true
when: [acyclic, no-suspension]
status: lean
lean: TopologyByExample.CWZeroExtension.homology
lean_proof: "(TopologyByExample.CWZeroExtension.homology m s o).mpr ⟨h_no_suspension, h_acyclic⟩"
---
The positive integral homology of $Y$ vanishes by [acyclicity](first.md).
Thus in positive degrees the [homology of $Z$](../results/homology.md)
is the [torsion-free homology of $F$](../../../spaces/four-square-suspension-wedge/torsion-free-homology.md).
In degree zero it is infinite cyclic by [path connectedness](connected.md). $\blacksquare$
