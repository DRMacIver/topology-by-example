---
name: 'Sizes of bases, networks and the topology'
order: 2
status: lean
lean: TopologyByExample.TaggedLevels.Blocks.cardinalities
---
## Statement

The least infinite cardinal bounding the size of some
[network](../../../properties/countable-network.md) is $\aleph_0$.
For a [$k$-network](../../../properties/countable-k-network.md) the
corresponding bound is $\mathfrak b$, the
[bounding number](../../../theorems/bounding-dominating-splitting-numbers.md). The
[character and weight](../../tagged-level-compactum/results/character.md)
and the number of open sets are also $\mathfrak b$.

## Proof

*Networks and bases.* Singletons give a countable network. There
are $\mathfrak b$ traces and countably many singletons. Complements
of their finite unions give a base of size at most $\mathfrak b$.
Every base is a $k$-network, since a compact set inside an open set
is covered by finitely many basic open sets contained in that open
set.

*Local bases.* Let $\mathcal U$ be an open local base at $0$. For
each $U\in\mathcal U$, choose a finite family of traces and singletons
whose union contains $\mathbb N\setminus U$ and misses $0$.
For every $f\in S$ some $U\in\mathcal U$ is contained in
$\mathbb N\setminus C_f$. Its chosen family must include $C_f$,
since every other member meets $C_f$
[only finitely](../noetherian.md). Thus these finite families
together contain $\mathfrak b$ traces. It follows that
$|\mathcal U|\ge\mathfrak b$, giving the lower bound for both
character and weight.

*Open sets and $k$-networks.* Every open set is compact by
[Noetherianity](../noetherian.md). Taking this set itself as both
the compact set and the open set in the definition of a $k$-network
shows that it is a finite union of members of the network.
An infinite cardinal bounding the size of a $k$-network also
bounds the number of such unions. Hence it bounds the number of
open sets, which in turn bounds the weight. Thus the character,
weight, $k$-network weight and number of open sets all equal $\mathfrak b$.
$\blacksquare$
