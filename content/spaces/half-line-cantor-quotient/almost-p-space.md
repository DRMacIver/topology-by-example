---
value: true
status: lean
lean: TopologyByExample.HalfLineCantorQuotient.almostP_of
lean_proof: |
  by
    have : LocallyCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
    have : SigmaCompactSpace (Set.Ici (0 : ℝ)) := isClosed_Ici.sigmaCompactSpace
    exact TopologyByExample.HalfLineCantorQuotient.almostP_of
      (TopologyByExample.almostP_stoneCechRemainder TopologyByExample.BetaHalfLineRemainder.HalfLine)
---
The compact copy $e[B]$ is closed and has empty interior. Otherwise
some nonempty open set of $H^*$ inside $e[B]$ would contain a point
isolated in $e[B]$, since $B$ has
[dense isolated points](../stone-cech-naturals/dense-isolated-points.md).
That point would be isolated in the nontrivial connected Hausdorff space
$H^*$, a contradiction.

A nonempty $G_\delta$ in $Q$ pulls back to a nonempty $G_\delta$ in
$H^*$, whose interior is nonempty by the
[almost P property](../beta-half-line-remainder/almost-p-space.md).
Removing $e[B]$ from this interior leaves a nonempty open set. Each
point of that set has a singleton fibre, so the set is saturated and
its image is open in $Q$. $\blacksquare$
