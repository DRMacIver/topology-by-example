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
