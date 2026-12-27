---
value: false
status: lean
lean: TopologyByExample.RankedSupports.Mixed.no_fixed
lean_proof: '(TopologyByExample.Homeomorph.homeomorphismFixedPointProperty_iff TopologyByExample.RankedSupports.single).not.mp (TopologyByExample.RankedSupports.Mixed.no_fixed (fun _ : Unit ↦ false))'
---
Projection onto the sole coordinate identifies the product $Y_k$
for $J=\{0\}$ and $k(0)=0$ with this space. Apply the
[corresponding result for products](../../families/ranked-support-products/values/homeomorphism-fixed-point-property.md).
$\blacksquare$
