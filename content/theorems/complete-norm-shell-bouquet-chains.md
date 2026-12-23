---
name: Real-valued functions and chains in complete norm-shell bouquets
kind: transfer
operator: complete-norm-shell-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.pseudocompact]
  - [~result.strongly-connected]
  - [~result.countable-chain-condition, arg1.countable]
  - [~result.lindelof, arg1.countable]
  - [~arg1.countable, result.separable]
  - [~arg1.countable, result.lindelof]
status: lean
lean: TopologyByExample.ShellBouquet.baire_chains
lean_proof: "TopologyByExample.ShellBouquet.baire_chains X"
---
## Statement

The [complete norm-shell bouquet](../operators/complete-norm-shell-bouquet.md) over a nonempty space $X$ is neither [pseudocompact](../properties/pseudocompact.md) nor [strongly connected](../properties/strongly-connected.md). If it is a [Lindelöf space](../properties/lindelof.md) or satisfies the [countable chain condition](../properties/countable-chain-condition.md), then $X$ is [countable](../properties/countable.md). If $X$ is countable, then the bouquet is [separable](../properties/separable.md) and Lindelöf.

## Proof

The model $Y$ of the bouquet is the [norm-shell dispersion extension of the sequence-split complete Erdős space](../spaces/erdos-split-dispersion-baire/index.md). It is [Hausdorff](../spaces/erdos-split-dispersion-baire/t2.md), [regular](../spaces/erdos-split-dispersion-baire/regular.md) and [Lindelöf](../spaces/erdos-split-dispersion-baire/lindelof.md), so it is paracompact. It is [connected](../spaces/erdos-split-dispersion-baire/has-dispersion-point.md) and has more than one point, and every subset of $P$ is closed. It is [not σ-compact](../spaces/erdos-split-dispersion-baire/sigma-compact.md), so it is not compact. It is also [separable](../spaces/erdos-split-dispersion-baire/separable.md) and [Lindelöf](../spaces/erdos-split-dispersion-baire/lindelof.md). The proof for the [norm-shell bouquet](norm-shell-bouquet-chains.md) uses only these facts, so it applies here. $\blacksquare$
