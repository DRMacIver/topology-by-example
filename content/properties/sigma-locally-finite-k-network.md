---
name: Has a σ-locally finite $k$-network
aliases: []
role: secondary
cross_ids:
  pi-base: P000118
lean: TopologyByExample.SigmaLocallyFiniteKNetwork X
lean_invariant: TopologyByExample.SigmaLocallyFiniteKNetwork.invariant
forms:
  noun: σ-locally finite $k$-network
  predicate: has a σ-locally finite $k$-network
  negation: has no σ-locally finite $k$-network
  plural: have a σ-locally finite $k$-network
  plural_negation: have no σ-locally finite $k$-network
---
## Definition

A **$k$-network** for $X$ is a family $\mathcal{N}$ of subsets of $X$ such that for every compact $K$ and open $U$ with $K \subseteq U$, some finite subfamily $\mathcal{F} \subseteq \mathcal{N}$ satisfies $K \subseteq \bigcup \mathcal{F} \subseteq U$.

A space $X$ has a **σ-locally finite $k$-network** if it admits a $k$-network $\mathcal{N} = \bigcup_{n \in \mathbb{N}} \mathcal{N}_n$ such that for each $n$, every point of $X$ has a neighbourhood meeting only finitely many members of $\mathcal{N}_n$.

## Motivation

This is the condition that defines the [$\aleph$-spaces](../theorems/aleph-space-implies-sigma-locally-finite-k-network.md) among regular Hausdorff spaces. It lies between having a [σ-locally finite base](../theorems/sigma-locally-finite-base-implies-sigma-locally-finite-k-network.md) and having a [σ-locally finite network](../theorems/sigma-locally-finite-k-network-implies-sigma-locally-finite-network.md). Both steps are proper: the [Arens space](../spaces/arens-space/index.md) has a σ-locally finite $k$-network but no such base, and the [Niemytzki plane](../spaces/niemytzki-plane/index.md) has a σ-locally finite network but no such $k$-network.
