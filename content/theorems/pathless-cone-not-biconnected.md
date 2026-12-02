---
name: Uniform lexicographic cones over nonempty Hausdorff spaces are not biconnected
kind: transfer
operator: pathless-cone
clauses:
  - [~arg1.t2, ~result.biconnected]
conditions: [arg1.nonempty]
lean: TopologyByExample.PathlessCone.not_biconnectedSpace
lean_proof: fun h hb ↦ by let := h; exact TopologyByExample.PathlessCone.not_biconnectedSpace hb
status: lean
---
## Statement

The uniform cone with lexicographic height over a nonempty Hausdorff space is
not biconnected.

## Proof

Choose $x\in X$. The radial map from $K$ to the cone sends $0_K$ to the apex
and $1_K$ to $(x,1_K)$, so it is nonconstant. It is continuous, and $K$ is
connected and locally connected. Every continuous map from such a space to a
[Hausdorff biconnected space is constant](continuous-maps-into-hausdorff-biconnected-spaces.md).
The cone therefore cannot be biconnected. $\blacksquare$
