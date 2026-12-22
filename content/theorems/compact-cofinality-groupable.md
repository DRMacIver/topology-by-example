---
name: 'A lower bound on compact cofinality from an ungroupable cover'
kind: general
concerns:
  properties: [k-lindelof, omega-choose-groupable, compact]
status: lean
lean: TopologyByExample.CoverGames.bounding_le_of_not_groupable
---
## Statement

Let $X$ be a [$k$-Lindelöf](../properties/k-lindelof.md) space with
an open $\omega$-cover having
[no groupable subcover](../properties/omega-choose-groupable.md).
Every family of compact subsets of $X$ cofinal under inclusion has
cardinality at least the [bounding number](../axioms/bounding-number-aleph-one.md)
$\mathfrak b$.

## Proof

A smaller cofinal family would give
[eventual finite selections from compact covers](eventual-compact-bounding.md),
hence [groupable subcovers of all open $\omega$-covers](eventual-compact-groupable.md).
$\blacksquare$
