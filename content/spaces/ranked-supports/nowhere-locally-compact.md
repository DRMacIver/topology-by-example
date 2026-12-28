---
value: true
status: lean
lean: TopologyByExample.RankedSupports.Mixed.nowhere
lean_proof: '(TopologyByExample.Homeomorph.nowhereLocallyCompactSpace_iff TopologyByExample.RankedSupports.single).mp (TopologyByExample.RankedSupports.Mixed.nowhere (fun _ : Unit ↦ false))'
---
Projection onto the sole coordinate identifies the product $Y_k$
for $J=\{0\}$ and $k(0)=0$ with this space. Apply the
[corresponding result for products](../../families/ranked-support-products/values/nowhere-locally-compact.md).
$\blacksquare$
