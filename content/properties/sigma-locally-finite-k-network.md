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

A σ-locally finite $k$-network is the defining ingredient of [$\aleph$-spaces](aleph-space.md), which are the [regular Hausdorff](regular-hausdorff.md) spaces admitting one. It sits strictly between having a [σ-locally finite base](sigma-locally-finite-base.md) and having a [σ-locally finite network](sigma-locally-finite-network.md), generalising the notion of a [countable $k$-network](countable-k-network.md) to the non-separable setting. Unlike bases, $k$-networks are well-behaved under quotient maps and function-space constructions, making them central to generalised metric space theory.
