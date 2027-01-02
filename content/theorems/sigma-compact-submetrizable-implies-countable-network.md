---
name: "\u03a3-compact, Submetrizable implies Has a countable network"
kind: implication
hypotheses: [sigma-compact, submetrizable]
conclusion: countable-network
status: lean
lean: TopologyByExample.CountableNetwork.of_sigmaCompactSpace_of_submetrizableSpace
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [submetrizable](../properties/submetrizable.md) space has a [countable network](../properties/countable-network.md).

## Proof

Let $X = \bigcup_{n \in \mathbb{N}} K_n$ with each $K_n$ compact, and let $\tau$ be a metrizable
topology on the set $X$ that is coarser than the topology of $X$. Each $K_n$ is compact for
$\tau$ too, so $(X, \tau)$ is σ-compact. Therefore $(X, \tau)$ is
[Lindelöf](sigma-compact-implies-lindelof.md), hence
[separable](lindelof-metrizable-implies-separable.md), hence
[second countable](separable-metrizable-implies-second-countable.md). Let $\mathcal{B}$ be a
countable base of $\tau$. We show that the countable family
$$\{B \cap K_n : B \in \mathcal{B},\ n \in \mathbb{N}\}$$
is a network for $X$, that is, that for every open set $U$ of $X$ and every $x \in U$ it has a
member $M$ with $x \in M \subseteq U$.

Choose $n$ with $x \in K_n$. The set $K_n \setminus U$ is closed in $K_n$, so it is compact in
$X$, and hence compact for $\tau$. As $\tau$ is Hausdorff, $K_n \setminus U$ is closed for
$\tau$. It does not contain $x$, so there is a $B \in \mathcal{B}$ with $x \in B$ and
$B \cap (K_n \setminus U) = \emptyset$. Then $x \in B \cap K_n \subseteq U$. $\blacksquare$
