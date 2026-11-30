---
name: The open extension of a nonempty space is not totally path disconnected
kind: transfer
operator: open-extension
clauses:
  - [~result.totally-path-disconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_totallyPathDisconnectedSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Choose $x \in X$. The space $X^{\triangledown}$ is [path connected](open-extension-path-connected.md), so a path joins the distinct points $x$ and $p$. $\blacksquare$
