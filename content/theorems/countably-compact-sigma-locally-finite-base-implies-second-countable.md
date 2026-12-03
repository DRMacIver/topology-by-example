---
name: Countably compact spaces with a σ-locally finite base are second countable
kind: implication
hypotheses: [countably-compact, sigma-locally-finite-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
---
## Statement

Every [countably compact](../properties/countably-compact.md) space with a
[σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[second countable](../properties/second-countable.md).

## Proof

Let $X$ be such a space, write its base as $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ with each $\mathcal{B}_n$ locally finite, and discard $\emptyset$ from every $\mathcal{B}_n$ (the remaining sets still form a base).

If some $\mathcal{B}_k$ were infinite, we could choose a sequence $(U_m)_{m \in \mathbb{N}}$ of pairwise distinct members of $\mathcal{B}_k$ and a point $x_m \in U_m$ for each $m \in \mathbb{N}$. By [countable compactness](../properties/countably-compact.md), the sequence $(x_m)_{m \in \mathbb{N}}$ has a cluster point $x \in X$. Every neighbourhood of $x$ contains $x_m$ for infinitely many $m$, and therefore meets infinitely many distinct members $U_m$ of $\mathcal{B}_k$, contradicting local finiteness of $\mathcal{B}_k$ at $x$. Thus each $\mathcal{B}_n$ is finite, and $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ is a countable base for $X$. $\blacksquare$
