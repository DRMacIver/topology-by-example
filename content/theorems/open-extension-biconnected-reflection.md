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

If $X$ is [connected](../properties/connected.md) and its [open extension](../operators/open-extension.md) is [biconnected](../properties/biconnected.md), then $X$ is biconnected.

## Proof

Write $X^*$ for the open extension of $X$ and $p$ for the added point. Because $X$ is connected by hypothesis, suppose for a contradiction that $X = A \cup B$ is a partition of $X$ into two disjoint connected subsets, each having at least two points.

Under the continuous inclusion $X \hookrightarrow X^*$, the sets $A$ and $B$ remain connected in $X^*$. Because the only open neighbourhood of $p$ in $X^*$ is the whole space $X^*$ and $B$ is nonempty, every neighbourhood of $p$ meets $B$, so $p \in \overline{B}$. Lying [between the connected set $B$ and its closure](preconnected-between-closure.md), the set $B \cup \{p\}$ is connected. Thus $A$ and $B \cup \{p\}$ partition $X^*$ into two disjoint connected subsets, each with at least two points, contradicting the biconnectedness of $X^*$. $\blacksquare$
