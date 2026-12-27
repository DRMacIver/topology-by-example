---
name: Deleting an endpoint of a dendroid
kind: general
concerns:
  properties: [path-connected, arc-connected]
status: lean
lean: TopologyByExample.Dendroids.end_iff_pathConnected
---
## Statement

A point $x$ of a [dendroid](dendroid-endpoints-exist.md) is an
endpoint precisely when its complement is path connected.

## Proof

If $x$ is an endpoint then the arc between any two other points
misses $x$. If $x$ lies strictly between $a,b$, every path from
$a$ to $b$ contains the whole arc $[a,b]$, since its image is a
subcontinuum. $\blacksquare$
