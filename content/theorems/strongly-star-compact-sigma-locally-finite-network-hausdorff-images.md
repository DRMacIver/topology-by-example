---
name: Countable networks on Hausdorff images of strongly star-compact spaces
kind: general
concerns: {properties: [strongly-star-compact, sigma-locally-finite-network, t2, countable-network]}
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.countableNetwork_of_surjective
---
## Statement

Every [Hausdorff](../properties/t2.md) continuous image of a
[strongly star-compact](../properties/strongly-star-compact.md)
space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [countable network](../properties/countable-network.md).

## Proof

Let $f:X\to Y$ be a continuous surjection onto a Hausdorff space.
Write a network for $X$ as $\bigcup_n\mathcal N_n$, where each
$\mathcal N_n$ is locally finite. For each $n$ the members of
$\mathcal N_n$ have [only finitely many distinct images](strongly-star-compact-locally-finite-images.md).
Together these images form a countable network. Indeed, given an
open neighbourhood $U$ of $y$, take $x$ with $f(x)=y$ and a
network member $N$ with $x\in N\subseteq f^{-1}(U)$. Then
$y\in f(N)\subseteq U$. $\blacksquare$
