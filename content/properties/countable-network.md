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

## Motivation

A countable network is the natural weakening of a countable base obtained by dropping the requirement that its members be open; regular spaces with a countable network are called cosmic spaces. Every [second-countable](second-countable.md) space has a countable network, and every space with a countable network is both [hereditarily separable](hereditarily-separable.md) and [hereditarily Lindelöf](hereditarily-lindelof.md). Because the property is preserved by continuous images, countable products, and subspaces, it provides a well-behaved class of spaces that captures much of the combinatorial tameness of second-countability without requiring a countable base.
