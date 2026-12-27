---
name: Small homotopies cannot avoid interior points of the spine
kind: general
concerns:
  properties: [compact, metrizable, totally-path-disconnected]
status: lean
lean: TopologyByExample.WeightedSubsetCone.not_smallPushes
---
## Statement

Let $C$ be a compact [totally path disconnected](../properties/totally-path-disconnected.md)
metric space with a point $p$ and let $m<1$. In the
[weighted subset cone](weighted-subset-cone.md) $X_m$, no interior
point of the spine is [homotopically unstable](unstable-point-localization.md).

## Proof

Fix $m<t<1$. Use the maximum metric in the coordinates of the cone,
since any two compatible metrics on a compact space are uniformly
equivalent. Choose
$$
0<\varepsilon<\min\{t-m,(1-t)/2\}.
$$
Suppose $H$ is a homotopy from the identity moving every point
less than $\varepsilon$ at every time. The track of $\sigma(m)$ stays
below the apex, so its support is continuously defined and admissible
at the common height one. By [rigidity](weighted-sets-paths.md) this
support stays equal to $\{p\}$.

Let $f$ be the last map. The path $s\mapsto f(\sigma(s))$ for
$m\le s\le(1+t)/2$ also stays below the apex by the displacement
bound. The same rigidity argument shows that it keeps the support
$\{p\}$ of its starting point. Its height starts below $t$ and ends
above $t$, so $f$ hits $\sigma(t)$. $\blacksquare$
