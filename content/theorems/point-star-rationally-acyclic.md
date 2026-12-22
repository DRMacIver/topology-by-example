---
name: Rational acyclicity of a star of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.rationally-acyclic, result.rationally-acyclic]
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.rational"
status: lean
lean: TopologyByExample.PointStar.rational
---
## Statement

If $X$ is [rationally acyclic](../properties/rationally-acyclic.md), then so is
its [star of pointed copies](../operators/point-star.md).

## Proof

The star contains the hub and is [path connected](point-star-path-connected.md).
The rational homology of $X$ vanishes in every positive degree, so
[the same holds](point-star-vanishing.md) for the star. $\blacksquare$
