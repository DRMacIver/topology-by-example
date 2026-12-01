---
name: Biconnectedness descends from the open extension of a connected space
kind: transfer
operator: open-extension
clauses:
  - [~arg1.connected, ~result.biconnected, arg1.biconnected]
status: lean
lean: TopologyByExample.OpenExtension.biconnectedSpace_of_openExtension
lean_proof: "fun _ _ ↦ TopologyByExample.OpenExtension.biconnectedSpace_of_openExtension"
---
## Statement

If $X$ is [connected](../properties/connected.md) and its
[open extension](../operators/open-extension.md) is
[biconnected](../properties/biconnected.md), then $X$ is biconnected.

## Proof

Write $p$ for the added point. Suppose $X=A\cup B$ is a partition into two
connected sets, each with at least two points. The inclusion of $X$ into its
open extension preserves connectedness. Every neighbourhood of $p$ meets the
nonempty set $B$, so $p\in\overline B$. Thus $B\cup\{p\}$ is connected, since it lies
[between a connected set and its closure](preconnected-between-closure.md).
The sets $A$ and $B\cup\{p\}$ partition the extension into two connected sets,
each with at least two points, contradicting biconnectedness. $\blacksquare$
