---
name: The open extension of a nonempty space is not totally disconnected
kind: transfer
operator: open-extension
clauses:
  - [~result.totally-disconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_totallyDisconnectedSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [totally disconnected](../properties/totally-disconnected.md).

## Proof

The space $X^{\triangledown}$ is [connected](open-extension-connected.md) and has at least two points, $p$ and a point of $X$, so it is a connected subset with more than one point. $\blacksquare$
