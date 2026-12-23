---
name: Covering properties and sequences in split uniform rim bouquets
kind: transfer
operator: split-uniform-rim-bouquet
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
lean: TopologyByExample.SeqTreeBouquet.rich_coverings
lean_proof: "TopologyByExample.SeqTreeBouquet.rich_coverings X"
---
## Statement

Let $X$ be a nonempty space. The [split uniform rim bouquet](../operators/split-uniform-rim-bouquet.md) over $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [sequentially discrete](../properties/sequentially-discrete.md) if and only if $X$ has the same property. If it is [countably paracompact](../properties/countably-paracompact.md), then so is $X$. The bouquet [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The model $Y$ of the bouquet is the [Baire sequentially discrete uniform bridge tree](../spaces/seq-uniform-bridge-tree-baire/index.md). It is [Hausdorff](../spaces/seq-uniform-bridge-tree-baire/t2.md), [paracompact](../spaces/seq-uniform-bridge-tree-baire/paracompact.md) and [connected](../spaces/seq-uniform-bridge-tree-baire/biconnected.md) with more than one point, and every subset of $P$ is closed. It is also [sequentially discrete](../spaces/seq-uniform-bridge-tree-baire/sequentially-discrete.md) and contains a [copy of $\beta\mathbb N$](../spaces/seq-uniform-bridge-tree-baire/contains-beta-nat.md). The proof for the [norm-shell bouquet](norm-shell-bouquet-coverings.md) uses only these facts, so it applies here. $\blacksquare$
