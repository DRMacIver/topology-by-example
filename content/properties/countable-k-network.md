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

## Motivation

Spaces with a countable $k$-network—known as $\aleph_0$-spaces—generalise [second-countable](second-countable.md) spaces by replacing bases with networks that approximate compact sets rather than just single points. They sit strictly between second-countable spaces and spaces with a [countable network](countable-network.md), and behave well under function-space constructions: the compact-open topology on continuous maps between $\aleph_0$-spaces again has a countable $k$-network. This makes the property central in generalised metric space theory and the study of mapping spaces.
