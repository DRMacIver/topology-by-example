---
name: Has a countable network
aliases: []
role: secondary
cross_ids:
  pi-base: P000182
lean: TopologyByExample.CountableNetwork X
lean_invariant: TopologyByExample.CountableNetwork.invariant
forms:
  noun: countable network
  predicate: has a countable network
  negation: has no countable network
  plural: have a countable network
  plural_negation: have no countable network
---
## Definition

A **network** for $X$ is a family $\mathcal{N}$ of subsets of $X$ such that whenever $x \in U$ and $U$ is open, some $N \in \mathcal{N}$ satisfies $x \in N \subseteq U$. The members of a network need not be open.

A space $X$ has a **countable network** if it admits a network with at most countably many members.
