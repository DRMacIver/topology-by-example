---
name: Covering properties and sequences in complete norm-shell bouquets
kind: transfer
operator: complete-norm-shell-bouquet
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
lean: TopologyByExample.ShellBouquet.baire_coverings
lean_proof: "TopologyByExample.ShellBouquet.baire_coverings X"
---
## Statement

Let $X$ be a nonempty space. The [complete norm-shell bouquet](../operators/complete-norm-shell-bouquet.md) over $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [sequentially discrete](../properties/sequentially-discrete.md) if and only if $X$ has the same property. If it is [countably paracompact](../properties/countably-paracompact.md), then so is $X$. The bouquet [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The model $Y$ of the bouquet is the [norm-shell dispersion extension of the sequence-split complete Erdős space](../spaces/erdos-split-dispersion-baire/index.md). It is [Hausdorff](../spaces/erdos-split-dispersion-baire/t2.md), [regular](../spaces/erdos-split-dispersion-baire/regular.md) and [Lindelöf](../spaces/erdos-split-dispersion-baire/lindelof.md), so it is paracompact. It is [connected](../spaces/erdos-split-dispersion-baire/has-dispersion-point.md) and has more than one point, and every subset of $P$ is closed. It is also [sequentially discrete](../spaces/erdos-split-dispersion-baire/sequentially-discrete.md) and contains a [copy of $\beta\mathbb N$](../spaces/erdos-split-dispersion-baire/contains-beta-nat.md). The proof for the [norm-shell bouquet](norm-shell-bouquet-coverings.md) uses only these facts, so it applies here. $\blacksquare$
