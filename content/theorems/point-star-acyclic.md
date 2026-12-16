---
name: Acyclicity of a star of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.acyclic, result.acyclic]
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.acyclic"
status: lean
lean: TopologyByExample.PointStar.acyclic
---
## Statement

If $X$ is [acyclic](../properties/acyclic.md), then so is
its [star of pointed copies](../operators/point-star.md).

## Proof

The star contains the hub and is [path connected](point-star-path-connected.md).
The integral homology of $X$ vanishes in every positive degree, so
[the same holds](point-star-vanishing.md) for the star. $\blacksquare$
