---
name: Real-valued functions and chains in norm-shell bouquets
kind: transfer
operator: norm-shell-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.pseudocompact]
  - [~result.strongly-connected]
  - [~result.countable-chain-condition, arg1.countable]
  - [~result.lindelof, arg1.countable]
  - [~arg1.countable, result.separable]
  - [~arg1.countable, result.lindelof]
status: lean
lean: TopologyByExample.ShellBouquet.meagre_chains
lean_proof: "TopologyByExample.ShellBouquet.meagre_chains X"
---
## Statement

The [norm-shell bouquet](../operators/norm-shell-bouquet.md) over a nonempty space $X$ is neither [pseudocompact](../properties/pseudocompact.md) nor [strongly connected](../properties/strongly-connected.md). If it is a [Lindelöf space](../properties/lindelof.md) or satisfies the [countable chain condition](../properties/countable-chain-condition.md), then $X$ is [countable](../properties/countable.md). If $X$ is countable, then the bouquet is [separable](../properties/separable.md) and Lindelöf.

## Proof

The model $Y$ of the bouquet is the [norm-shell dispersion extension of the sequence-split Erdős space](../spaces/erdos-split-dispersion-meagre/index.md). It is [Hausdorff](../spaces/erdos-split-dispersion-meagre/t2.md), [regular](../spaces/erdos-split-dispersion-meagre/regular.md) and [Lindelöf](../spaces/erdos-split-dispersion-meagre/lindelof.md), so it is paracompact. It is [connected](../spaces/erdos-split-dispersion-meagre/has-dispersion-point.md) and has more than one point, and every subset of $P$ is closed. It is not [σ-compact](../spaces/erdos-split-dispersion-meagre/sigma-compact.md), so it is not compact. The projection $\pi$ of the bouquet onto $Y$ is a continuous surjection, and pseudocompactness and strong connectedness pass to continuous images. A pseudocompact paracompact Hausdorff space is compact, so $Y$ is not pseudocompact. As $Y$ is completely regular with more than one point, it has a nonconstant continuous real function, so it is not strongly connected.

The space $Y$ is a connected $T_1$ space with more than one point, so it has no isolated point. It follows that $Y\setminus P$ is not empty: otherwise every subset of $Y$ would be closed. The sets $\{x\}\times(Y\setminus P)$ for $x\in X$ are open in the bouquet, nonempty and pairwise disjoint. So $X$ is countable if the bouquet satisfies the countable chain condition. Now fix $y\in Y\setminus P$. The set $\pi^{-1}(y)$ is closed, it has exactly one point in each copy, and each of its points is isolated in it. If the bouquet is a Lindelöf space, then this closed discrete subspace is countable, and so is $X$.

The space $Y$ is [separable](../spaces/erdos-split-dispersion-meagre/separable.md) and [Lindelöf](../spaces/erdos-split-dispersion-meagre/lindelof.md). If $X$ is countable, the bouquet is the union of countably many copies of $Y$, so it is separable and Lindelöf too. $\blacksquare$
