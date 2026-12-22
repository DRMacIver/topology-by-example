---
name: 'Network and $\pi$-base'
aliases: [network, '$k$-network', '$\pi$-base', pseudobase, local base, neighbourhood base]
topics: [countability, set-theory-and-cardinals]
summary: 'Families of sets weakening the notion of a topological base: networks (not required to be open), $k$-networks (capturing compact sets), and $\pi$-bases (dense in the open-set lattice).'
---
## Definition

Let $X$ be a topological space.

- A **neighbourhood base** (or **local base**) at $x \in X$ is a family $\mathcal{B}_x$ of neighbourhoods of $x$ such that every neighbourhood of $x$ contains some $B \in \mathcal{B}_x$.
- A **network** for $X$ is a family $\mathcal{N}$ of subsets of $X$ (not necessarily open) such that every open set is a union of members of $\mathcal{N}$; equivalently, whenever $x \in U$ with $U$ open, there exists $N \in \mathcal{N}$ with $x \in N \subseteq U$.
- A **$k$-network** for $X$ is a family $\mathcal{N}$ of subsets of $X$ such that whenever $K \subseteq U$ with $K$ compact and $U$ open, there is a finite subfamily $\mathcal{F} \subseteq \mathcal{N}$ with $K \subseteq \bigcup \mathcal{F} \subseteq U$.
- A **$\pi$-base** (or **pseudobase**) for $X$ is a family $\mathcal{P}$ of nonempty open subsets of $X$ such that every nonempty open subset of $X$ contains some $P \in \mathcal{P}$.
- A *local $\pi$-base* at $x \in X$ is a family $\mathcal{P}_x$ of nonempty open subsets of $X$ such that every neighbourhood of $x$ contains some $P \in \mathcal{P}_x$ (the sets $P$ need not contain $x$).

## Related properties and cardinal functions

Every base is simultaneously a network, a $k$-network, and (removing $\emptyset$) a $\pi$-base. Countability of these families defines several key classes of spaces:

- Having a countable network is [countable network](../properties/countable-network.md) (and regular Hausdorff spaces with a countable network are [cosmic](../properties/cosmic.md)).
- Having a countable $k$-network is [countable $k$-network](../properties/countable-k-network.md) (and regular Hausdorff spaces with one are [$\aleph_0$-spaces](../properties/aleph-zero-space.md)).
- Having a countable $\pi$-base is [countable $\pi$-weight](../properties/countable-pi-weight.md), and having a countable local $\pi$-base at every point is [countable $\pi$-character](../properties/countable-pi-character.md).

The minimal infinite sizes of these families are the cardinal functions network weight ($\mathrm{nw}$), $\pi$-weight ($\pi w$), and $\pi$-character ($\pi\chi$).
