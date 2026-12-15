---
name: 'Hemicompact submetrizable spaces have a countable $k$-network'
kind: implication
hypotheses: [hemicompact, submetrizable]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.CountableKNetwork.of_hemicompact_submetrizable
---
## Statement

Every [hemicompact](../properties/hemicompact.md)
[submetrizable](../properties/submetrizable.md) space has a
[countable $k$-network](../properties/countable-k-network.md).

## Proof

Choose compact sets $K_n$ such that each compact subset of $X$ lies in
some $K_n$. A coarser metric topology on $X$ induces the original topology
on each $K_n$, since the identity from the compact subspace to its Hausdorff
image is a homeomorphism. Each $K_n$ therefore has a countable base
$\mathcal B_n$. Indeed, finite covers by balls of radius $1/m$ for
positive integers $m$ give a countable base on taking their union.

The family $\bigcup_n\mathcal B_n$ is countable. If a compact set $A$
lies in an open set $U$, take $n$ with $A\subseteq K_n$. Finitely many
members of $\mathcal B_n$ contained in $U\cap K_n$ cover $A$ by
[the base criterion for a $k$-network](second-countable-implies-countable-k-network.md).
$\blacksquare$
