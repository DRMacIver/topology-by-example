---
name: Biconnectedness descends from the closed extension of a connected space
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.connected, ~result.biconnected, arg1.biconnected]
status: lean
lean: TopologyByExample.ClosedExtension.biconnectedSpace_of_closedExtension
lean_proof: "fun _ _ ↦ TopologyByExample.ClosedExtension.biconnectedSpace_of_closedExtension"
---
## Statement

If $X$ is [connected](../properties/connected.md) and its
[closed extension](../operators/closed-extension.md) is
[biconnected](../properties/biconnected.md), then $X$ is biconnected.

## Proof

Write $p$ for the added point. Suppose $X=A\cup B$ is a partition into two
connected sets, each with at least two points. The inclusion of $X$ into its
closed extension preserves connectedness. Every nonempty open subset of
$B\cup\{p\}$ contains $p$, so this subspace is connected. Thus $A$ and
$B\cup\{p\}$ partition the extension into two connected sets, each with at
least two points, contradicting biconnectedness. $\blacksquare$
