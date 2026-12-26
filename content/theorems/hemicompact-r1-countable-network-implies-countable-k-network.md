---
name: Hemicompact R₁ spaces with a countable network have a countable $k$-network
kind: implication
hypotheses: [hemicompact, r1, countable-network]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.CountableKNetwork.of_hemicompact_r1_network
---
## Statement

Every [hemicompact](../properties/hemicompact.md)
[R₁](../properties/r1.md) space with a
[countable network](../properties/countable-network.md) has a
[countable $k$-network](../properties/countable-k-network.md).

## Proof

Choose compact sets $K_n$ such that every compact set lies in some
$K_n$. Each $K_n$ is R₁, and the traces of the network members give
it a countable network. Its Kolmogorov quotient is
[compact](kolmogorov-quotient-compact.md) and
[Hausdorff](kolmogorov-quotient-r1.md) with a
[countable network](kolmogorov-quotient-countable-network.md), hence
[second countable](compact-hausdorff-countable-network-second-countable.md).
Thus [$K_n$ itself is second countable](kolmogorov-quotient-second-countable.md).

Take the union of countable bases for all the $K_n$. If a compact set
$K$ lies in an open set $U$, choose $n$ with $K\subseteq K_n$. The
basis members for $K_n$ contained in $U$ cover $K$, and finitely many
suffice by compactness. $\blacksquare$
