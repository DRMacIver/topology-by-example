---
name: Real-valued functions and chains in split uniform rim bouquets
kind: transfer
operator: split-uniform-rim-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.pseudocompact]
  - [~result.strongly-connected]
  - [~result.countable-chain-condition]
  - [~result.lindelof]
status: lean
lean: TopologyByExample.SeqTreeBouquet.rich_chains
lean_proof: "TopologyByExample.SeqTreeBouquet.rich_chains X"
---
## Statement

The [split uniform rim bouquet](../operators/split-uniform-rim-bouquet.md) over a nonempty space $X$ is neither [pseudocompact](../properties/pseudocompact.md) nor [strongly connected](../properties/strongly-connected.md). It is not a [Lindelöf space](../properties/lindelof.md), and it does not satisfy the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The model $Y$ of the bouquet is the [Baire sequentially discrete uniform bridge tree](../spaces/seq-uniform-bridge-tree-baire/index.md). It is [Hausdorff](../spaces/seq-uniform-bridge-tree-baire/t2.md), [paracompact](../spaces/seq-uniform-bridge-tree-baire/paracompact.md) and [connected](../spaces/seq-uniform-bridge-tree-baire/biconnected.md) with more than one point, and every subset of $P$ is closed. It is not compact, since $P$ is an infinite set all of whose subsets are closed. It is [not Lindelöf](../spaces/seq-uniform-bridge-tree-baire/lindelof.md), so it does not satisfy the countable chain condition either, because a paracompact space with this condition is a Lindelöf space.

The projection of the bouquet onto $Y$ is a continuous surjection, and all four properties pass to continuous images. So the bouquet is not a Lindelöf space and does not satisfy the countable chain condition. A pseudocompact paracompact Hausdorff space is compact, so $Y$ is not pseudocompact. As $Y$ is completely regular with more than one point, it has a nonconstant continuous real function, so it is not strongly connected. $\blacksquare$
