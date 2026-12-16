---
name: Fraga–Rodrigues countably compact group
aliases: [Fraga–Rodrigues free Abelian group]
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesGroup
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle01
forms:
  subject: the Fraga–Rodrigues countably compact group
references:
- {source: fraga-rodrigues-2026-wallace-problem, locator: "Theorem 1.1"}
---
## Definition

Let $I$ be the initial ordinal of $\mathfrak{c}$, and let $G = \bigoplus_{i \in I} \mathbb{Z}$ be the free Abelian group on $I$. By a transfinite fusion construction in ZFC, construct a point-separating family $\mathcal{H}$ of group homomorphisms $G \to \mathbb{T}$ such that, for every injective sequence $(s_n)_{n \in \mathbb{N}}$ in $G$, there exist a strictly increasing subsequence $(s_{n_k})$, a free ultrafilter $p$ on $\mathbb{N}$, and an index $\iota \in I$ strictly above all coordinates occurring in the supports of the terms $s_n$ for which $(s_{n_k})$ converges along $p$ to the basis generator $e_\iota$ in the initial topology induced by $\mathcal{H}$, while no injective sequence in $G$ converges to any point of $G$.

The *Fraga–Rodrigues countably compact group* is $G$ equipped with this initial topology.

## Description

This space [admits a topological group structure](admits-topological-group-structure.md) and is [Hausdorff](t2.md), [countably compact](countably-compact.md), and of [cardinality $\mathfrak{c}$](cardinality-c.md), yet it [has no nontrivial convergent sequence](has-nontrivial-convergent-sequence.md) and is not [$\omega$-bounded](omega-bounded.md). Its nonnegative cone carries the [Fraga–Rodrigues Wallace semigroup](../fraga-rodrigues-wallace-semigroup/index.md).
