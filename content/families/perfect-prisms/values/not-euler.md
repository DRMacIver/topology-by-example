---
property: euler-characteristic-zero
value: false
when: [two]
status: lean
lean: TopologyByExample.CWPerfect.euler
lean_proof: "fun h ↦ h_two ((TopologyByExample.CWPerfect.euler odd torsion o hf).mp h)"
---
The [homology calculation](first.md) gives $\chi(B_2)=1+1=2$.
The [positive integral homology of $D$](../../torsion-prisms/values/homology.md)
is torsion, so $\chi(D)=1$. Counting products of cells with the sign
given by the sum of their dimensions gives $\chi(B_2\times D)=2$.
Thus in both cases the space has Euler characteristic two by the
[deformation retraction](../index.md). $\blacksquare$
