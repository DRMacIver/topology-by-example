---
value: true
status: lean
lean: TopologyByExample.almostP_stoneCechRemainder
lean_proof: |
  by
    have : LocallyCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
    have : SigmaCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.sigmaCompactSpace
    exact TopologyByExample.almostP_stoneCechRemainder TopologyByExample.BetaHalfLineHighWeightRemainder.HalfProd
---
The cube $K=[0,1]^{2^{\mathfrak c}}$ is compact Hausdorff. Its product
with the half-line is locally compact Hausdorff and has a countable
compact cover by the sets $[0,n]\times K$. Apply the
[Stone–Čech remainder theorem](../../theorems/stone-cech-remainder-locally-compact-sigma-compact-almost-p.md).
$\blacksquare$
