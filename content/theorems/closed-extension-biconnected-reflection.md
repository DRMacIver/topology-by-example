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

If $X$ is [connected](../properties/connected.md) and its [closed extension](../operators/closed-extension.md) $X^+$ is [biconnected](../properties/biconnected.md), then $X$ is biconnected.

## Proof

Since $X$ is connected by hypothesis, it suffices to show that $X$ cannot be partitioned into two connected subsets each having at least two points. Write $p$ for the added point of $X^+$, and suppose for contradiction that $X = A \cup B$ is a partition into two disjoint connected sets each with at least two points. The inclusion $X \hookrightarrow X^+$ is continuous, so $A$ is connected in $X^+$. Every nonempty open subset of $B \cup \{p\}$ in $X^+$ contains $p$, so no two nonempty open subsets of $B \cup \{p\}$ are disjoint; hence $B \cup \{p\}$ is connected. Thus $A$ and $B \cup \{p\}$ partition $X^+$ into two connected sets each having at least two points, contradicting biconnectedness of $X^+$. $\blacksquare$

The connectedness hypothesis on $X$ cannot be omitted: if $X$ is the two-point discrete space, then $X^+$ is connected and has three points (hence is biconnected), whereas $X$ is disconnected and therefore not biconnected.
