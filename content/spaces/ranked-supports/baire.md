---
value: false
status: lean
lean: TopologyByExample.RankedSupports.Mixed.not_baire
lean_proof: '(TopologyByExample.Homeomorph.baireSpace_iff TopologyByExample.RankedSupports.single).not.mp (TopologyByExample.RankedSupports.Mixed.not_baire (fun _ : Unit ↦ false))'
---
Projection onto the sole coordinate identifies the product $Y_k$
for $J=\{0\}$ and $k(0)=0$ with this space. Apply the
[corresponding result for products](../../families/ranked-support-products/values/baire.md).
$\blacksquare$
