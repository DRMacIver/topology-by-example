---
value: true
status: lean
lean: TopologyByExample.almostP_stoneCechRemainder
lean_proof: |
  by
    have : LocallyCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
    have : SigmaCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.sigmaCompactSpace
    exact TopologyByExample.almostP_stoneCechRemainder TopologyByExample.BetaHalfLineRemainder.HalfLine
---
The half-line is locally compact Hausdorff and the intervals $[0,n]$
give a countable compact cover. Apply the
[Stone–Čech remainder theorem](../../theorems/stone-cech-remainder-locally-compact-sigma-compact-almost-p.md).
$\blacksquare$
