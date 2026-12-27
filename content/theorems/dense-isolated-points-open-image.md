---
name: 'Dense isolated points under continuous open maps'
kind: general
concerns:
  properties: [dense-isolated-points]
status: lean
lean: TopologyByExample.DenseIsolatedPoints.map
---
## Statement

If $f:X\to Y$ is continuous and open with dense range and $X$ has
[dense isolated points](../properties/dense-isolated-points.md), then
$Y$ has dense isolated points.

## Proof

Each nonempty open subset of $Y$ has nonempty open preimage. Choose an
isolated point there. Its singleton is open, so its image is an open
singleton in the given set. $\blacksquare$
