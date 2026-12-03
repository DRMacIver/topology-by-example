---
name: Uniform cones with lexicographic height preserve local connectedness
kind: transfer
operator: pathless-cone
clauses:
  - [~arg1.locally-connected, result.locally-connected]
status: lean
lean: TopologyByExample.PathlessCone.locallyConnectedSpace
lean_proof: "fun _ ↦ TopologyByExample.PathlessCone.locallyConnectedSpace"
---
## Statement

If $X$ is [locally connected](../properties/locally-connected.md), then the [uniform cone with lexicographic height](../operators/pathless-cone.md) $C_K(X)$ is locally connected.

## Proof

Every open strip $\{z \in C_K(X) : h(z) < \varepsilon\}$ is connected because each point $(x, t)$ in the strip is joined to the apex by the connected radial image of $[0_K, t]$. At a positive-height point, the open cylinder $X \times (K \setminus \{0_K\})$ is locally connected because $X$ and $K \setminus \{0_K\}$ are locally connected. $\blacksquare$
