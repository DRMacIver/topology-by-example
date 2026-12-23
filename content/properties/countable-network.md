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

A network is a base whose members need not be open. A countable one is enough for several consequences of [second countability](second-countable.md): the space is [hereditarily Lindelöf](../theorems/countable-network-implies-hereditarily-lindelof.md) and [hereditarily separable](../theorems/countable-network-implies-hereditarily-separable.md), and a [T₀ space](../theorems/countable-network-t0-implies-cardinality-at-most-c.md) with a countable network has at most $\mathfrak c$ points. Every [countable](../theorems/countable-implies-countable-network.md) space has a countable network, namely its singletons. The [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) has both hereditary properties but no countable network.
