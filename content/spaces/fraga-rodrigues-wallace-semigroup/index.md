---
name: Fraga–Rodrigues Wallace semigroup
aliases: [Fraga–Rodrigues nonnegative cone]
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle01
forms:
  subject: the Fraga–Rodrigues Wallace semigroup
references:
- {source: fraga-rodrigues-2026-wallace-problem, locator: "Corollary 1.2"}
---
## Definition

Let $G = \bigoplus_{i \in I} \mathbb{Z}$ be the [Fraga–Rodrigues countably compact group](../fraga-rodrigues-countably-compact-group/index.md), where $I$ is the initial ordinal of $\mathfrak{c}$. The *Fraga–Rodrigues Wallace semigroup* is the nonnegative cone
$$S = \{x \in G : x(i) \ge 0 \text{ for all } i \in I\},$$
equipped with the subspace topology inherited from $G$ and coordinatewise addition.

## Description

This space is [completely regular](completely-regular.md), [Hausdorff](t2.md), [countably compact](countably-compact.md), and of [cardinality $\mathfrak{c}$](cardinality-c.md), with [no nontrivial convergent sequence](has-nontrivial-convergent-sequence.md). Under coordinatewise addition it is a [commutative Tychonoff Wallace semigroup](results/wallace-semigroup.md): a countably compact, two-sided cancellative topological semigroup that is not a group, answering Wallace's question in ZFC.
