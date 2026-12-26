---
name: 'The obstruction to injective paths'
status: lean
lean: TopologyByExample.DirectionalInterval.no_injective
order: 5
---
## Statement

Every nonempty open subspace of the three-labelled line fails
injective path connectedness.

## Proof

Every connected set meeting levels on both sides of $t$ contains
$O(t)$. Otherwise the disjoint sectors of $L(t)$ and $R(t)$
separate it.

An injective path must have injective level map. Indeed if it visited
a level twice, it would visit a different level in between, since a
fibre has only three points. Take $t$ strictly between the two levels.
On the way out and again on the way back the path would pass through
$O(t)$.

Every nonempty open set contains all three labels over an interval
of levels, by taking a small interval on an allowed side of one of
its points. Two distinct labels over one of these levels cannot be
joined by an injective path. $\blacksquare$
