---
name: Has a countable $k$-network
aliases: []
role: main
cross_ids:
  pi-base: P000183
lean: TopologyByExample.CountableKNetwork X
lean_invariant: TopologyByExample.CountableKNetwork.invariant
forms:
  noun: countable $k$-network
  predicate: has a countable $k$-network
  negation: has no countable $k$-network
  plural: have a countable $k$-network
  plural_negation: have no countable $k$-network
---
## Definition

A **$k$-network** for $X$ is a family $\mathcal{N}$ of subsets of $X$ such that for every compact $K$ and open $U$ with $K \subseteq U$, some finite subfamily $\mathcal{F} \subseteq \mathcal{N}$ satisfies $K \subseteq \bigcup \mathcal{F} \subseteq U$.

A space $X$ has a **countable $k$-network** if it admits a $k$-network with at most countably many members.

## Motivation

A countable $k$-network approximates every compact set inside every open set containing it, but its members need not be open. The property lies between [second countability](../theorems/second-countable-implies-countable-k-network.md) and having a [countable network](../theorems/countable-k-network-implies-countable-network.md), and differs from both: the [Arens space](../spaces/arens-space/index.md) has a countable $k$-network but no countable base, and the [cofinite topology on the reals](../spaces/cofinite-reals/index.md) has a countable network but no countable $k$-network. The [regular Hausdorff spaces with this property](../theorems/regular-hausdorff-countable-k-network-implies-aleph-zero-space.md) are the [$\aleph_0$-spaces](aleph-zero-space.md).

On countable Fréchet–Urysohn $T_1$ spaces there is a
[criterion in terms of the individual ideals at each point](../theorems/transversal-single-network.md).
