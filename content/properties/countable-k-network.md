---
name: Has a countable $k$-network
aliases: []
role: secondary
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
