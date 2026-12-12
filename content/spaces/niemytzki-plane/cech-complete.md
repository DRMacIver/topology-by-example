---
value: true
status: lean
lean: TopologyByExample.Niemytzki.cechComplete
---
At stage $n \ge 1$, use tangent discs of radius $1/n$ together with
their points of tangency on the axis. At a point of height $h>0$
use the set of points of height at least $h/2$. Intersect each
neighbourhood with the closed Euclidean unit ball about its centre.

Consider an ultrafilter containing a member of each cover. It has a
Euclidean limit $p$ in the closed upper half-plane by compactness of
the first bounding ball there. If $p$ is above the axis, convergence
holds in the [same topology](results/open-half-plane-euclidean.md).
If $p$ is on the axis, each chosen neighbourhood must have $p$ in
its Euclidean closure. The neighbourhoods centred above the axis
are bounded away from it. The closed tangent discs meet the axis
only at their point of tangency. Thus all chosen discs are tangent
at $p$ and they shrink to give a neighbourhood base there. The
[cover criterion](../../theorems/cech-complete-cover-criterion.md) applies. $\blacksquare$
