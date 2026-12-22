---
name: Local connectedness and a countable dispersion set give separability under the countable chain condition
kind: implication
hypotheses: [locally-connected, has-countable-dispersion-set, countable-chain-condition]
conclusion: separable
status: lean
lean: TopologyByExample.DispersionOpenCovers.separable_of_ccc
---
## Statement

A [locally connected](../properties/locally-connected.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and the [countable chain condition](../properties/countable-chain-condition.md)
is [separable](../properties/separable.md).

## Proof

Let $D$ be a countable dispersion set. Each open set missing $D$
consists of isolated points. Indeed, each of its points lies in a
connected open neighbourhood inside it, which must be a singleton.

There are only countably many isolated points, since their singletons
are pairwise disjoint nonempty open sets. Adjoining these points to
$D$ gives a countable dense set. $\blacksquare$
