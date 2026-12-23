---
name: K-topology on $[-2, 2]$
aliases: []
cross_ids: {}
construction: base
lean:
  type: TopologyByExample.KInterval
  module: TopologyByExample.Spaces.KInterval
forms:
  subject: the K-topology on $[-2, 2]$
---
## Definition

Let $K = \{1/n : n = 1, 2, 3, \dots\}$ and give $\mathbb{R}$ the [K-topology](../k-topology/index.md), whose open sets are the sets $U \setminus B$ with $U$ open in the Euclidean topology and $B \subseteq K$. The space $I_K$ is the closed interval $[-2, 2]$ with the subspace topology inherited from the K-topology on $\mathbb{R}$.

## Description

Because the K-topology is finer than the Euclidean topology, the identity map from $I_K$ to $[-2, 2]$ with its usual topology is a continuous bijection, so $I_K$ is [submetrizable](submetrizable.md). It is [second countable](second-countable.md), as a subspace of a second countable space, and [not regular](regular.md), because $0$ and the closed set $K$ have no disjoint open neighbourhoods.

Every real-valued function continuous on $I_K$ is also continuous for the usual topology on $[-2, 2]$: at $0$, points of $K$ can be approximated by points outside $K$, where the two topologies agree. Consequently every continuous real-valued function on $I_K$ is bounded, so $I_K$ is [pseudocompact](pseudocompact.md). By the same lifting argument, every continuous self-map of $I_K$ induces a continuous self-map of the usual interval $[-2, 2]$, which has a fixed point; hence $I_K$ has the [fixed-point property](fixed-point-property.md).
