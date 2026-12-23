---
name: Has a σ-locally finite network
aliases: []
role: secondary
cross_ids:
  pi-base: P000117
lean: TopologyByExample.SigmaLocallyFiniteNetwork X
lean_invariant: TopologyByExample.SigmaLocallyFiniteNetwork.invariant
forms:
  noun: σ-locally finite network
  predicate: has a σ-locally finite network
  negation: has no σ-locally finite network
  plural: have a σ-locally finite network
  plural_negation: have no σ-locally finite network
---
## Definition

A **network** for $X$ is a family $\mathcal{N}$ of subsets of $X$ such that whenever $x \in U$ and $U$ is open, some $N \in \mathcal{N}$ satisfies $x \in N \subseteq U$. The members of a network need not be open.

A space $X$ has a **σ-locally finite network** if it admits a network $\mathcal{N} = \bigcup_{n \in \mathbb{N}} \mathcal{N}_n$ such that for each $n$, every point of $X$ has a neighbourhood meeting only finitely many members of $\mathcal{N}_n$.

## Motivation

Having a σ-locally finite network relaxes the Nagata–Smirnov condition of having a [σ-locally finite base](sigma-locally-finite-base.md) by dropping the requirement that the members of the family be open. Together with [regular Hausdorffness](regular-hausdorff.md), it defines [σ-spaces](sigma-space.md), one of the broadest and best-behaved classes of generalised metric spaces. It also generalises having a [countable network](countable-network.md) from the separable to the non-separable setting, and is preserved by countable products, subspaces, and closed images.
