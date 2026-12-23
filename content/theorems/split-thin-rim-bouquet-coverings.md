---
name: Covering properties and sequences in split thin rim bouquets
kind: transfer
operator: split-thin-rim-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
  - [~arg1.sequentially-discrete, result.sequentially-discrete]
  - [~result.sequentially-discrete, arg1.sequentially-discrete]
  - [result.contains-beta-nat]
status: lean
lean: TopologyByExample.SeqTreeBouquet.rim_coverings
lean_proof: "TopologyByExample.SeqTreeBouquet.rim_coverings X"
---
## Statement

Let $X$ be a nonempty space. The [split thin rim bouquet](../operators/split-thin-rim-bouquet.md) over $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [sequentially discrete](../properties/sequentially-discrete.md) if and only if $X$ has the same property. If it is [countably paracompact](../properties/countably-paracompact.md), then so is $X$. The bouquet [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The model $Y$ of the bouquet is the [sequentially discrete thin rim tree](../spaces/seq-thin-rim-tree/index.md). It is [Hausdorff](../spaces/seq-thin-rim-tree/t2.md), [paracompact](../spaces/seq-thin-rim-tree/paracompact.md) and [connected](../spaces/seq-thin-rim-tree/biconnected.md) with more than one point, and every subset of $P$ is closed. It is also [sequentially discrete](../spaces/seq-thin-rim-tree/sequentially-discrete.md) and contains a [copy of $\beta\mathbb N$](../spaces/seq-thin-rim-tree/contains-beta-nat.md). The proof for the [norm-shell bouquet](norm-shell-bouquet-coverings.md) uses only these facts, so it applies here. $\blacksquare$
