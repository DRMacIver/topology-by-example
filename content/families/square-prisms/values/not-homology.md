---
property: torsion-free-homology
value: false
when: [product]
status: lean
lean: TopologyByExample.CWSquarePrisms.homology
lean_proof: "fun h ↦ h_product ((TopologyByExample.CWSquarePrisms.homology a o).mp h)"
---
The [integral homology calculation for the two attachments](../../torsion-prisms/values/homology.md)
gives $H_1(K)=\mathbb Z/2$ and $H_2(D)=\mathbb Z/2$. After
[retracting to $Y$](../index.md), project to the factor $K$ or $D$.
Fixing a point in $Q$ at prism height zero gives a section, so the
class of order two injects into the homology of the whole space.
$\blacksquare$
