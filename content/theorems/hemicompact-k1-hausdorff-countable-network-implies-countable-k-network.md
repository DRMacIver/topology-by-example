---
name: Hemicompact $k_1$-Hausdorff spaces with a countable network have a countable $k$-network
kind: implication
hypotheses: [hemicompact, k1-hausdorff, countable-network]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.CountableKNetwork.of_hemicompact_k1Hausdorff_network
---
## Statement

Every [hemicompact](../properties/hemicompact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space with a
[countable network](../properties/countable-network.md) has a
[countable $k$-network](../properties/countable-k-network.md).

## Proof

Choose compact sets $K_n$ such that every compact subset lies in some
$K_n$. Each $K_n$ is Hausdorff and inherits a countable network by
restriction. Thus it has a
[countable base](compact-hausdorff-countable-network-second-countable.md).

The union of these bases is a countable $k$-network. Indeed, if a
compact set $K$ lies in an open set $U$, take $n$ with $K\subseteq K_n$.
Finitely many members of the base for $K_n$ cover $K$ inside
$U\cap K_n$. $\blacksquare$
