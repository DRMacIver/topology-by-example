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

The [uniform cone with lexicographic height](../operators/pathless-cone.md) over
a nonempty [Hausdorff](../properties/t2.md) space is not
[biconnected](../properties/biconnected.md).

## Proof

Because $X$ is nonempty, we may choose a point $x \in X$. Define the radial map
$r_x : K \to C_K(X)$ by $r_x(0_K) = v$ and $r_x(t) = (x, t)$ for $t > 0_K$. As
shown in the proof that [every such cone is connected](pathless-cone-connected.md),
$r_x$ is continuous; it is nonconstant since $r_x(0_K) = v \ne (x, 1_K) = r_x(1_K)$.

Because $X$ is Hausdorff, $C_K(X)$ is [Hausdorff](pathless-cone-t2.md). The
height space $K$ is
[connected](../spaces/lexicographic-hilbert-cube/connected.md) and
[locally connected](../spaces/lexicographic-hilbert-cube/locally-connected.md),
and every continuous map from a connected, locally connected space to a
[Hausdorff biconnected space is constant](continuous-maps-into-hausdorff-biconnected-spaces.md).
Therefore $C_K(X)$ cannot be biconnected. $\blacksquare$

The nonemptiness hypothesis is necessary: when $X = \emptyset$, the cone
$C_K(\emptyset) = \{v\}$ is a one-point space and is therefore biconnected.
