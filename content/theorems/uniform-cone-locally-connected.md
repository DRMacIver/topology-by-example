---
name: Uniform-height cones preserve local connectedness
kind: transfer
operator: uniform-cone
rule: all-implies
property: locally-connected
lean: TopologyByExample.UniformCone.locallyConnectedSpace
status: lean
---
## Statement

If $X$ is [locally connected](../properties/locally-connected.md), then its [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is locally connected.

## Proof

The cylinder $X \times (0, 1]$ is an open subspace of $C_u(X)$ carrying the product topology, and is locally connected as a product of two locally connected spaces; hence every positive-height point has a neighbourhood base of connected open sets.

At the apex $v$, the open strips $S_\varepsilon = \{v\} \cup (X \times (0, \varepsilon))$ ($\varepsilon > 0$) form an open neighbourhood base. Each strip $S_\varepsilon$ is path connected—every point $(x, t) \in S_\varepsilon$ is joined to $v$ by the continuous radial segment $s \mapsto (x, s t)$ for $s \in (0, 1]$ and $0 \mapsto v$—and is therefore connected. $\blacksquare$
