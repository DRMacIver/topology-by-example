---
property: euler-characteristic-zero
value: true
when: [three]
status: lean
lean: TopologyByExample.CWPerfect.euler
lean_proof: "(TopologyByExample.CWPerfect.euler odd torsion o hf).mpr h_three"
---
The [homology calculation](first.md) gives
$\chi(B_3)=1-1=0$. Euler characteristic is multiplicative here
because products of cells give a finite cell structure with dimensions
adding. Hence $\chi(B_3\times D)=0$ as well. The
[deformation retraction](../index.md) preserves Euler characteristic.
$\blacksquare$
