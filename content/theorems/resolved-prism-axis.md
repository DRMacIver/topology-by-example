---
name: 'Connected preimages of intervals on the prism axis'
kind: general
concerns:
  properties: [connected, compact, t2]
status: lean
lean: TopologyByExample.LuzinResolution.connected_axis
---
## Statement

Let $\pi:X_E\to B$ be the projection from the
[resolved prism](resolved-prism.md). For any interval
$J\subseteq[-1,1]$ the preimage
$\pi^{-1}[J\times\{0\}\times\{0\}]$ is connected.

## Proof

Each fibre is either a singleton or an interval. In a fibre $F_x$
over a site $x\in E\cap[-1,1]$, the free coordinate $z_x$ is
a continuous bijection to $[-1,1]$ from a compact space.
It is therefore a homeomorphism.

The projection is closed by compactness. Its restriction to the
preimage of the indicated interval is still closed as a map to
that interval. If this preimage split into two disjoint nonempty
closed sets, their images would be closed in the interval and
disjoint since every fibre is connected. This would disconnect
the interval. $\blacksquare$
