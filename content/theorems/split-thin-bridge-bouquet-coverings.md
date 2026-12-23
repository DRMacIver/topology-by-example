---
name: Covering properties and sequences in split thin bridge bouquets
kind: transfer
operator: split-thin-bridge-bouquet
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
lean: TopologyByExample.SeqTreeBouquet.thin_coverings
lean_proof: "TopologyByExample.SeqTreeBouquet.thin_coverings X"
---
## Statement

Let $X$ be a nonempty space. The [split thin bridge bouquet](../operators/split-thin-bridge-bouquet.md) over $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [sequentially discrete](../properties/sequentially-discrete.md) if and only if $X$ has the same property. If it is [countably paracompact](../properties/countably-paracompact.md), then so is $X$. The bouquet [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The model $Y$ of the bouquet is the [sequentially discrete thin bridge tree](../spaces/seq-thin-bridge-tree/index.md). It is [Hausdorff](../spaces/seq-thin-bridge-tree/t2.md), [paracompact](../spaces/seq-thin-bridge-tree/paracompact.md) and [connected](../spaces/seq-thin-bridge-tree/biconnected.md) with more than one point, and every subset of $P$ is closed. It is also [sequentially discrete](../spaces/seq-thin-bridge-tree/sequentially-discrete.md) and contains a [copy of $\beta\mathbb N$](../spaces/seq-thin-bridge-tree/contains-beta-nat.md). The proof for the [norm-shell bouquet](norm-shell-bouquet-coverings.md) uses only these facts, so it applies here. $\blacksquare$
