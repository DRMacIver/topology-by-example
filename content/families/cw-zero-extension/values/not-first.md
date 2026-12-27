---
property: trivial-first-homology
value: false
when: [nonacyclic]
status: lean
lean: TopologyByExample.CWZeroExtension.first
lean_proof: "fun h ↦ h_nonacyclic ((TopologyByExample.CWZeroExtension.first m s o).mp h)"
---
In each of the three cases
[$P$](../../../spaces/real-projective-plane/trivial-first-homology.md),
[$D$](../../../spaces/dihedral-projective-bundle/trivial-first-homology.md)
and [$L$](../../torsion-prisms/values/homology.md), the first integral homology
contains an element of order two. This persists in $Z$ by the
[direct sum formula](../results/homology.md). $\blacksquare$
