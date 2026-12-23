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

A network is like a base, but its members need not be open. This property is the common generalisation of having a [countable network](../theorems/countable-network-implies-sigma-locally-finite-network.md) and having a [σ-locally finite base](sigma-locally-finite-base.md). It holds in every [developable](../theorems/developable-implies-sigma-locally-finite-network.md) space and in every [CW-complex](../theorems/cw-complex-implies-sigma-locally-finite-network.md), and with the regular Hausdorff axioms it defines the [σ-spaces](../theorems/regular-hausdorff-sigma-locally-finite-network-implies-sigma-space.md). In a [Lindelöf](../theorems/sigma-locally-finite-network-lindelof-implies-countable-network.md) space such a network can be replaced by a countable one.
