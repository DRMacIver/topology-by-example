---
name: 'Every Hausdorff image is a singleton'
order: 1
status: lean
lean: TopologyByExample.CofiniteTorus.constant
---
## Statement

Every continuous map to a Hausdorff space is constant.

## Proof

By the [invariance criterion](../../../theorems/cofinite-mapping-torus-maps.md)
the map comes from a continuous function $f$ on the rational
labels satisfying $f(x/2)=f(x)$. Since $x/2^n\to 0$, continuity
and uniqueness of limits imply $f(x)=f(0)$. $\blacksquare$
