---
value: false
status: lean
lean: TopologyByExample.RankedSupports.Mixed.not_complete
lean_proof: '(TopologyByExample.Homeomorph.completelyNormalSpace_iff TopologyByExample.RankedSupports.single).not.mp (TopologyByExample.RankedSupports.Mixed.not_complete (fun _ : Unit ↦ false))'
---
Taking the [product](../../families/ranked-support-products/index.md)
with a single factor and the original support rule yields a
homeomorphic space. Apply its
[finite-support obstruction](../../families/ranked-support-products/values/completely-normal.md).
$\blacksquare$
