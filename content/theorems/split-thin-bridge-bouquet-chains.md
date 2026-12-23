---
name: Real-valued functions and chains in split thin bridge bouquets
kind: transfer
operator: split-thin-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.pseudocompact]
  - [~result.strongly-connected]
  - [~result.countable-chain-condition, arg1.countable]
  - [~result.lindelof, arg1.countable]
  - [~arg1.countable, result.separable]
  - [~arg1.countable, result.lindelof]
status: lean
lean: TopologyByExample.SeqTreeBouquet.thin_chains
lean_proof: "TopologyByExample.SeqTreeBouquet.thin_chains X"
---
## Statement

The [split thin bridge bouquet](../operators/split-thin-bridge-bouquet.md) over a nonempty space $X$ is neither [pseudocompact](../properties/pseudocompact.md) nor [strongly connected](../properties/strongly-connected.md). If it is a [Lindelöf space](../properties/lindelof.md) or satisfies the [countable chain condition](../properties/countable-chain-condition.md), then $X$ is [countable](../properties/countable.md). If $X$ is countable, then the bouquet is [separable](../properties/separable.md) and Lindelöf.

## Proof

The model $Y$ of the bouquet is the [sequentially discrete thin bridge tree](../spaces/seq-thin-bridge-tree/index.md). It is [Hausdorff](../spaces/seq-thin-bridge-tree/t2.md), [paracompact](../spaces/seq-thin-bridge-tree/paracompact.md) and [connected](../spaces/seq-thin-bridge-tree/biconnected.md) with more than one point, and every subset of $P$ is closed. It is not compact, since $P$ is an infinite set all of whose subsets are closed. It is also [separable](../spaces/seq-thin-bridge-tree/separable.md) and [Lindelöf](../spaces/seq-thin-bridge-tree/lindelof.md). The proof for the [norm-shell bouquet](norm-shell-bouquet-chains.md) uses only these facts, so it applies here. $\blacksquare$
