---
value: false
status: lean
lean: TopologyByExample.RankedSupports.Mixed.meagre
lean_proof: '(TopologyByExample.Homeomorph.secondCategory_iff TopologyByExample.RankedSupports.single).not.mp (fun h ↦ h (TopologyByExample.RankedSupports.Mixed.meagre (fun _ : Unit ↦ false)))'
---
Projection onto the sole coordinate identifies the product $Y_k$
for $J=\{0\}$ and $k(0)=0$ with this space. Apply the
[corresponding result for products](../../families/ranked-support-products/values/second-category.md).
$\blacksquare$
