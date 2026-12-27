---
name: Connectedness of the kernel of steadiness
kind: general
concerns:
  properties: [compact, path-connected, arc-connected]
status: lean
lean: TopologyByExample.Dendroids.kernel_continuum
---
## Statement

In a dendroid the [kernel of steadiness](dendroid-kernel.md)
is compact and path connected whenever nonempty.

## Proof

Each image in the intersection defining the kernel is a
subcontinuum, hence closed and arc convex by hereditary
unicoherence. These properties pass to intersections. Thus the
kernel is closed in a compact space and contains the arc between
any two of its points. $\blacksquare$
