---
value: false
status: lean
lean: TopologyByExample.RankedSupports.Mixed.not_hereditary
lean_proof: '(TopologyByExample.Homeomorph.hereditaryRealcompact_iff TopologyByExample.RankedSupports.single).not.mp (TopologyByExample.RankedSupports.Mixed.not_hereditary (fun _ : Unit ↦ false))'
---
Taking the [product](../../families/ranked-support-products/index.md)
with a single factor and the original support rule yields a
homeomorphic space. Apply its
[finite-support obstruction](../../families/ranked-support-products/values/hereditarily-realcompact.md).
$\blacksquare$
