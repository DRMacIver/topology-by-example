---
value: true
status: lean
lean: TopologyByExample.almostP_stoneCechRemainder
lean_proof: |
  by
    have : LocallyCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
    have : SigmaCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.sigmaCompactSpace
    exact TopologyByExample.almostP_stoneCechRemainder (TopologyByExample.HalfCylinder.Base (Fin 1 → unitInterval))
---
The half-strip is locally compact Hausdorff and the rectangles
$[0,n]\times[0,1]$ form a countable compact cover. Apply the
[Stone–Čech remainder theorem](../../theorems/stone-cech-remainder-locally-compact-sigma-compact-almost-p.md).
$\blacksquare$
