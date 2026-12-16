---
name: 'Cut points of ultraconnected spaces are closed'
kind: implication
hypotheses: [ultraconnected, has-cut-point]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.HasCutPoint.closed_of_ultraconnected
cross_ids:
  pi-base: [T000618]
---
## Statement

An [ultraconnected](../properties/ultraconnected.md) space with a [cut point](../properties/has-cut-point.md) has a closed point.

## Proof

Let $p$ be a cut point. Lift a separation of the punctured space to two closed sets of the whole space by taking the closures of the two pieces. Their intersection is contained in $\{p\}$, and ultraconnectedness makes it nonempty. Thus $\{p\}$ is closed. $\blacksquare$
