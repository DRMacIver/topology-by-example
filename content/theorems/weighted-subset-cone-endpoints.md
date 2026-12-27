---
name: The lower endpoints of the rays are exactly the homotopically unstable points
kind: general
concerns:
  properties: [compact, connected, metrizable, totally-path-disconnected]
status: lean
lean: TopologyByExample.WeightedSubsetCone.smallPushes_iff
---
## Statement

Let $C$ be a nondegenerate compact connected
[totally path disconnected](../properties/totally-path-disconnected.md)
metric space with a point $p$. Take its
[weighted subset cone](weighted-subset-cone.md) $X_m$ with $m\le0$.
For a support $K$ occurring below the apex, the *lower endpoint* of
its ray is the point $(b,K)$ where $b$ is the least height in $[m,1]$
at which $K$ is [admissible](weighted-sets-closed.md). This least
height exists by closedness of the admissibility condition.

The [homotopically unstable points](unstable-point-localization.md)
of $X_m$ are exactly these lower endpoints.

## Proof

*Lower endpoints are homotopically unstable.* The
[contraction to the apex](weighted-subset-cone.md) strictly increases
every height below one at each positive time, leaving the support
unchanged until reaching the apex. Thus at every positive time it
misses all lower endpoints. Restricting to a sufficiently short
initial interval and rescaling gives an arbitrarily small homotopy
by compactness.

*No other points are homotopically unstable.* The
[stability of the apex](weighted-subset-cone-apex.md) excludes the
apex. Suppose the support $K$ of a point $(t,K)$ occurs also at
a lower height $s$. Put $r=(1+t)/2$ and take the segment of this
ray between $s$ and $r$. Use the maximum metric in the coordinates
of the cone. All compatible metrics on a compact space are uniformly
equivalent.

A homotopy from the identity moving points less than
$\min(t-s,r-t,1-r)$ keeps this whole segment below the apex.
Along each track the support is continuous and admissible at height
one, hence [constant](weighted-sets-paths.md). Thus the final map
sends the segment into the same ray. Its endpoint heights lie on
opposite sides of $t$, so it must hit $(t,K)$. $\blacksquare$
